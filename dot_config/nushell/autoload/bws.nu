# Load BWS_ACCESS_TOKEN into the current Nushell session from the personal
# Bitwarden vault without writing the token to disk or registry.
def --env bws-unlock [] {
    if (which bw | is-empty) {
        error make { msg: "bw (bitwarden-cli) is not installed" }
    }
    $env.BW_SESSION = (bw unlock --raw)
    $env.BWS_ACCESS_TOKEN = (bw get password "bws-access-token")
}
