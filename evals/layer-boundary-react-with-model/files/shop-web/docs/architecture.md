# Architecture

This is the confirmed architecture model of shop-web.

<!-- archmyrules:model -->
```json
{
  "archmyrules": 1,
  "status": "confirmed",
  "sections": [
    {
      "root": ".",
      "stack": "ts",
      "packages": [],
      "layers": [
        {
          "name": "components",
          "paths": [
            "src/features/*/components/**"
          ],
          "mayDependOn": [
            "hooks"
          ]
        },
        {
          "name": "hooks",
          "paths": [
            "src/features/*/hooks/**"
          ],
          "mayDependOn": [
            "api"
          ]
        },
        {
          "name": "api",
          "paths": [
            "src/features/*/api/**"
          ],
          "mayDependOn": []
        }
      ],
      "modules": [
        {
          "name": "orders",
          "path": "src/features/orders",
          "publicApi": []
        },
        {
          "name": "users",
          "path": "src/features/users",
          "publicApi": []
        }
      ],
      "rules": [
        {
          "id": "components-use-hooks-not-api",
          "kind": "layer",
          "text": "Components use hooks, never the feature api modules.",
          "reason": "ADR 0003",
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
