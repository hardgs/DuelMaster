-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28124263, "Morphtronic Cameran", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "\u{25cf} While in Attack Position: When this card is destroyed by battle, you can Special Summon 1 Level 4 or lower \"Morphtronic\" monster from your hand or Graveyard, except \"Morphtronic Cameran\". \u{25cf} While in Defense Position: \"Morphtronic\" monsters on the field cannot be targeted by effects.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "morphtronic" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
