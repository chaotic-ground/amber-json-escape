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

Use at your own risk.

## Functions

This list is generated from the doc comments by `scripts/docs.sh`, which runs `amber docs`.

<!-- docs start -->

### `has_control`

```ab
pub fun has_control(text: Text): Bool
```

Tells whether `text` contains a control character.

### `json_string`

```ab
pub fun json_string(text: Text): Text
```

Returns `text` as a JSON string literal, quotes included.

<!-- docs end -->

## License

[MPL-2.0](LICENSE)
