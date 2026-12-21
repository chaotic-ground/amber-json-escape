# amber-json-escape

JSON string escaping for [Amber](https://amber-lang.com), split out of
[ambeson](https://github.com/chaotic-ground/ambeson).

## Usage

Add it to your `Jura.toml` and run `jura install` ([Jura](https://github.com/chaotic-ground/jura)):

```toml
[dependencies]
"github.com/chaotic-ground/amber-json-escape" = "main"
```

```ab
import { json_string } from "github.com/chaotic-ground/amber-json-escape/escape.ab"

main {
    echo(json_string("say \"hi\"\n"))  // "say \"hi\"\n"
}
```

| Function | Returns |
| --- | --- |
| `json_string(text)` | `text` as a JSON string literal, quotes included |
| `has_control(text)` | Whether `text` contains a control character |

Use at your own risk.

## License

[MPL-2.0](LICENSE)
