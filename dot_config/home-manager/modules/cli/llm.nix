{ pkgs, ... }:

let
  markitdown-all = pkgs.markitdown.overridePythonAttrs (old: {
    dependencies = (old.dependencies or [ ]) ++ old.optional-dependencies.all;
  });
in
{
  home.packages = with pkgs; [
    # Opencode
    opencode
    opencode-desktop

    # Convert file to markdown (less token consumption)
    markitdown-all
    markitdown-mcp

    # Convert documents to markdown (OCR)
    # tesseract or paddleocr
  ];
}
