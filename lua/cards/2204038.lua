-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2204038, "Valkyrie Brunhilde", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by your opponent's Spell effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack: You can have this card lose exactly 1000 DEF, and if you do, your \"Valkyrie\" monsters cannot be destroyed by battle this turn.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "valkyrie" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
