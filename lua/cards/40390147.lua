-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40390147, "Starliege Lord Galaxion", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn: You can detach 1 or 2 Xyz Materials from this card; apply this effect, depending on the number you detached.\n\u{25cf} 1: Special Summon 1 \"Galaxy-Eyes Photon Dragon\" from your hand.\n\u{25cf} 2: Special Summon 1 \"Galaxy-Eyes Photon Dragon\" from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "galaxy-eyes photon dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "galaxy-eyes photon dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
