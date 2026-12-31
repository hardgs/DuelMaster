-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65150219, "Armor Ninjitsu Art of Freezing", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack, if you control a \"Ninja\" monster: You can flip this card face-up; negate that attack and end the Battle Phase.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) and #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "ninja" }, kind = "monster" } }, g) > 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
