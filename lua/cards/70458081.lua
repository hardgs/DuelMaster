-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70458081, "Performapal Thunderhino", function(c)
  c:ignition{
    range = { "grave" },
    description = "If a \"Performapal\" card(s) you control, except \"Performapal Thunderhino\", would be destroyed by battle or card effect while this card is in your Graveyard, you can banish this card instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
