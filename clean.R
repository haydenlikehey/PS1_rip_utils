bins <- list.files(pattern = ".bin")
cues <- list.files(pattern = ".cue")
tocs <- list.files(pattern = ".toc")

to_be_cleaned <- c(bins, cues, tocs)

for (files in to_be_cleaned) {
    file.remove(files)
}