#!/usr/bin/env node
/**
 * SessionStart hook: prints the in-progress and next Task Master tasks.
 * Claude Code adds this output to Claude's context, so the current plan
 * survives new sessions, /clear, and compaction.
 *
 * Read-only. Prints nothing and exits 0 if the project does not use
 * Task Master, the CLI is not installed, or a command fails.
 */
import { exec } from 'node:child_process';
import { existsSync } from 'node:fs';
import path from 'node:path';

const MAX_TASKS = 10;
const projectDir = process.env.CLAUDE_PROJECT_DIR || process.cwd();

/** Run a fixed task-master command and parse its JSON output. */
function runJson(args) {
	return new Promise((resolve) => {
		// exec uses a shell, which Windows needs to run npm's .cmd shims.
		exec(
			`task-master ${args}`,
			{
				cwd: projectDir,
				timeout: 15000,
				maxBuffer: 20 * 1024 * 1024,
				env: { ...process.env, TASKMASTER_SKIP_AUTO_UPDATE: '1' }
			},
			(error, stdout) => {
				if (error) return resolve(null);
				try {
					resolve(JSON.parse(stdout.slice(stdout.indexOf('{'))));
				} catch {
					resolve(null);
				}
			}
		);
	});
}

if (existsSync(path.join(projectDir, '.taskmaster'))) {
	const [active, next] = await Promise.all([
		runJson('list --status=in-progress --json'),
		runJson('next --format=json')
	]);
	const format = (task) => `- ${task.id}: ${task.title} (${task.status})`;
	const tasks = active?.tasks ?? [];
	const lines = [];

	if (tasks.length > 0) {
		lines.push('In progress:', ...tasks.slice(0, MAX_TASKS).map(format));
		if (tasks.length > MAX_TASKS) {
			lines.push(`- ...and ${tasks.length - MAX_TASKS} more`);
		}
	}
	if (next?.task) lines.push('Next task:', format(next.task));

	if (lines.length > 0) {
		console.log(
			[
				'Task Master state for this project:',
				...lines,
				'Run `task-master show <id>` for details and logged notes.'
			].join('\n')
		);
	}
}
