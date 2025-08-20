# phrack_pdfs
Phrack TXT Archives, downloaded, sorted, and rendered to a PDF, as a Dockerfile

These are **UNOFFICIAL** PDFs of the Phrack zine from https://phrack.org/.

I like plain text. My tablet reader does not. This repo has a small Dockerfile and script to mirror https://archives.phrack.org/issues/, sort the `.txt` sections correctly, and render as a PDF using libreoffice.


```bash
docker build . -t phrack && docker run --rm -v ./pdfs:/export phrack
```