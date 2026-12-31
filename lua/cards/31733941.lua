-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31733941, "Red-Eyes Toon Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control \"Toon World\" and your opponent controls no Toon monsters, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Special Summon 1 Toon monster from your hand, except \"Red-Eyes Toon Dragon\", ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
