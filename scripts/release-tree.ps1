# ------------------------------------------------------------
# RELEASE CLEANUP
# ------------------------------------------------------------

# Remove empty directories created by filtering.
Get-ChildItem $Release -Directory -Recurse |
    Sort-Object FullName -Descending |
    ForEach-Object {
        if (-not (Get-ChildItem $_.FullName -Force)) {
            Remove-Item $_.FullName -Force
        }
    }

# Show final release structure.
Write-Host ""
Write-Host "============================================================"
Write-Host "GENE PRODUCTION RELEASE TREE"
Write-Host "============================================================"

Get-ChildItem $Release -Recurse -File |
    ForEach-Object {
        $_.FullName.Substring($Release.Length + 1)
    } |
    Sort-Object

Write-Host ""
Write-Host "============================================================"
Write-Host "RELEASE CREATED"
Write-Host "============================================================"
Write-Host ""
Write-Host "Release directory:"
Write-Host $Release
Write-Host ""
Write-Host "This is a CLEAN RELEASE COPY."
Write-Host "Your original velocity-ai project was not modified."
Write-Host ""
