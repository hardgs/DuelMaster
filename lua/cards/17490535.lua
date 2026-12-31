-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17490535, "Alien Brain", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "battle_destroyed",
    mandatory = true,
    description = "When a Reptile-Type monster you control is destroyed by battle with an opponent's attacking monster and sent to the Graveyard: Take control of the opponent's monster, and if you do, it becomes Reptile-Type.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ race = "Reptile", kind = "monster" }, g.event.card, g)) end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
