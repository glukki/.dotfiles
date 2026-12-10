echo 99_nvm

# nvm.fish (installed by fisher from fish_plugins). Its conf.d/nvm.fish loads after
# this file and prepends the default version's bin to PATH, ahead of Homebrew's node.
set --global nvm_default_version lts
set --global nvm_default_packages \
    corepack \
    npm-check \
    serve \
    prettier \
    zx \
    wrangler \
    ynpx \
    bash-language-server \
    dockerfile-language-server-nodejs \
    @microsoft/compose-language-service \
    typescript-language-server \
    typescript

## nvm - calling `nvm use` automatically in a directory with a .nvmrc file
function __check_nvm --on-variable PWD --description 'Switch Node to the .nvmrc version'
    nvm use 2>/dev/null
    # 1: the .nvmrc version is not installed; 2: no .nvmrc or .node-version found.
    if test $status -eq 1
        nvm install
    end
end
