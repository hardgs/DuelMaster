-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57827484, "Shadow Delver", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card is treated as a Normal Monster while face-up on the field or in the Graveyard. While this card is face-up on the field, you can Normal Summon it to have it be treated as an Effect Monster with this effect:\n\u{25cf} Once per turn, you can select 1 face-up Level 4 or lower DARK monster you control.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "direct_attack", dur = "end_turn" })
    end,
  }
end)
