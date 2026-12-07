# deploy-window-e2e

Throwaway end-to-end fixture for obs "deploy windows". Two tiny nginx apps
(`k8s/` auto-sync, `k8s-manual/` manual-sync) whose page shows `version.txt`.
CI tests on every push to `k8s-deployment`, then pins the version into the
manifests with a `[skip ci]` commit — the same shape as production repos.
Safe to delete.
