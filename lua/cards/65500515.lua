-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65500515, "Squirt Squid", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when this card is targeted for an attack by an opponent's monster: You can move this card you control to another of your Main Monster Zones, then, Special Summon 1 \"Squid Ink Token\" (Aqua/WATER/Level 2/ATK ?/DEF 0).",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Squid Ink", atk = 0, def = 0, level = 2, attribute = "WATER" })
    end,
  }
end)
