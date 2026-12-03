bins <- list.files(pattern = ".bin")
bin2s <- list.files(pattern = ".bin2")
cues <- list.files(pattern = ".cue")
tocs <- list.files(pattern = ".toc")

to_be_cleaned <- c(bins, bin2s, cues, tocs)

for (files in to_be_cleaned) {
    file.remove(files)
}