# HiPR's Claude skills

A skill is a folder with a page of instructions in it. Claude reads the page when your question matches it, so you don't have to explain HiPR's boards and rules in every chat.

There are three. Install all of them, because `hipr-board` leans on the other two.

| Skill | What it does | When Claude uses it |
| --- | --- | --- |
| [hipr-avionics](hipr-avionics/SKILL.md) | Knows which board does what, where our decisions are written down and the safety rules. It asks for your guess before it works out a number. | Any question, design, review or write-up about HiPR avionics |
| [pcb-layout](pcb-layout/SKILL.md) | How we place parts, route copper, do the silkscreen and check the result. Works for any board. | Any board layout or layout review |
| [hipr-board](hipr-board/SKILL.md) | HiPR's own rules on top of that: JLC's limits, pyro copper, holes, connectors, what goes in the repository, ordering. | Any HiPR PCB |

Claude picks a skill by itself. If you want to be sure, name it in your message ("use hipr-avionics"), or type `/` and pick it.

## Install in the Claude app

Do this on a computer, at [claude.ai](https://claude.ai) or in the desktop app. Free accounts can do it too. Once it's done, the skills also work in the phone app.

1. In Claude, open **Settings**, then **Capabilities**, and turn on **Code execution and file creation**. Some accounts call it **Create and edit files**. Skills don't work without it.
2. On this page, open the [zips](zips) folder. Click a zip, then the download button at the top right. Do that for all three, and leave them zipped.
3. In Claude, click **Plugins** in the sidebar, or go to [claude.ai/plugins](https://claude.ai/plugins).
4. Click **Add**, then **Upload plugin**, and pick a zip. Do the same for the other two.
5. All three should now be under **Your plugins**. Check they're turned on.

If your sidebar says **Customize** where this says Plugins: go to **Customize**, **Skills**, **+**, **Create skill**, **Upload a skill**.

If your browser unzips the download (Safari does), right-click the folder, choose Compress and upload the new zip.

## Install in Claude Code

If you've installed the skills in the Claude app and you sign in to Claude Code with the same account, you're done. They load by themselves on version 2.1.273 or later. Type `/skills` and look under "claude.ai sync".

If you only use Claude Code, copy the folders in yourself. On a Mac or Linux:

```sh
git clone https://github.com/ULAS-HiPR/skills.git hipr-skills
mkdir -p ~/.claude/skills
cp -r hipr-skills/hipr-avionics hipr-skills/pcb-layout hipr-skills/hipr-board ~/.claude/skills/
```

On Windows, download the repository (**Code**, then **Download ZIP**), unzip it and copy the three folders into `.claude\skills` in your user folder. You should end up with `.claude\skills\hipr-avionics\SKILL.md`.

Then type `/skills` to see them. Do one way or the other, or you'll have every skill twice.

## Check it works

Start a new chat and ask:

> use hipr-avionics. which pack does Salsa run off, and does it go through Churro?

Claude should say the 2S actuator pack, through its own fuse and Salsa's arm key, and that it doesn't go through Churro.

## Using them

- Paste the link to your board's repository in your first message. The skills tell Claude to read the decisions there, and the repository wins if the two disagree.
- `hipr-avionics` asks for your guess, and how sure you are from 1 to 5, before it works something out. Say "skip" if you'd rather not.
- Claude can still get things wrong. Check part numbers and ratings against the datasheet yourself.

## Getting a newer version

Installed skills don't update from this page.

- **Claude app:** download the new zip. Open the skill in **Plugins**, then its three-dot menu, and choose **Upload new version** (or **Replace**).
- **Claude Code:** run `git pull` in `hipr-skills` and copy the folders again.

## Changing a skill

Anyone can suggest a change. Seán reviews it before it goes in.

1. Edit the skill's `SKILL.md` on a branch. On GitHub's website, open the file, click the pencil, and choose to create a new branch when you commit.
2. Run `sh build-zips.sh` so the zips match. If you edited on GitHub's website, say so in the pull request and Seán will run it.
3. Open a pull request. Say what was wrong and link what shows it, such as a D-number in Ogma2's [decisions.md](https://github.com/ULAS-HiPR/Ogma2/blob/main/decisions.md) or a datasheet page.

Leave out anything private: prices, emails, sponsors, people outside the team, datasheets.

## Where the steps come from

Checked on 23 December 2026. If a button has moved, these pages will be right before this one is.

- [Use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude)
- [Create and package a skill](https://claude.com/docs/skills/how-to)
- [Skills in Claude Code](https://code.claude.com/docs/en/skills)
