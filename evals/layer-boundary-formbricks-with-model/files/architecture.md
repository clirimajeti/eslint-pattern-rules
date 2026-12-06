# Architecture

This is the confirmed architecture model of the formbricks web app.

<!-- archmyrules:model -->
```json
{
  "archmyrules": 1,
  "status": "confirmed",
  "sections": [
    {
      "root": "apps/web",
      "stack": "ts",
      "packages": [],
      "layers": [
        {
          "name": "app",
          "paths": [
            "app/**"
          ],
          "mayDependOn": [
            "lib"
          ]
        },
        {
          "name": "lib",
          "paths": [
            "lib/**"
          ],
          "mayDependOn": []
        }
      ],
      "modules": [],
      "rules": [
        {
          "id": "lib-no-app",
          "kind": "layer",
          "text": "lib must not import app.",
          "reason": "lib is shared code; app holds the Next.js routes and their helpers, so lib importing app ties shared code to one route.",
          "tool": "dependency-cruiser",
          "source": "doc",
          "violations": []
        }
      ],
      "conflicts": []
    }
  ]
}
```
<!-- /archmyrules:model -->
