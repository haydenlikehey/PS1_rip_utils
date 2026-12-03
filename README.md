# PS1 Rip Utils

## Purpose
I've recently begun to back up my old PS1 games from disc to be used on Duckstation. As i've started to do so, i've encountered a few hiccups that I think could be avoided for others should the proper tools/documentation exist

## Requirements
There are only a few requirements to use the scripts included
- [cdrdao](https://github.com/cdrdao/cdrdao) 
  - Plus a companion tool included called toc2cue
- [R](https://www.r-project.org)
- POSIX shell (of your choice, I hope)
- chdman available from the [mame github](https://github.com/mamedev/mame) (or with the Arch Linux package [mame-tools](https://archlinux.org/packages/extra/x86_64/mame-tools/) available in the extra repo)

## Why are you using R for the cleanup?
I knew how to do cleanup in that language and already spent a bit of time learning how to handle program arguments and if statements in sh language, I just wanted it done. If you have a sh-based alternative I'm willing to merge it. Same with Powershell.

## What aforementioned hiccups inspired the publishing of this repo?
Previously, I'd had a lot of success dumping ISOs on Linux from DVDs, however dd didn't do well with PS1 CDs I was trying. Turns out that there are a lot of different standards for inscribing data on CDROMs that I wasn't familiar with. After some digging I came across cdrdao and even then I had a few more hiccups. One being the Namco Museum series having audio tracks that toc2cue did *not* outline correctly. A few of the added flags in the sh script helped sort this out so that the game doesn't blast me with static anymore. After these everything has been smooth sailing.

## Did you use any LLMs when creating this?
Honestly? I got a line from Gemini. The structure of the cdrdao call was crafted from a Google search-turned-prompt, but that's it. I had to modify it to do what I really wanted with the script argument and all.

## How to Use
Deposit the script in the directory you'd like to store the game and call the shell script with a single argument, viz. what you want the file's name to be without an extension like
```sh
bash ripps1.sh "game_name"
```

Once you've ensured the .chd file works as intended, you can call Rscript with the clean.R script as its argument
```sh
Rscript clean.R
```

This last step will clear the .bin, .cue., and .toc files that would otherwise clog your directory. .chd files (chunks of huge data) is a compression format that emulators like Duckstation can read games from directly.