-- GENERATED from src/game/scripts/gen/6178850.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(6178850, "Fighting Spirit", function(c)
  c:activate{
    description = "Equip to 1 face-up monster. it gains stats based on the game state",
    condition = function(g) return g:cards({ player = "both", location = "monster", faceUp = true }).some(function(h) return true end) end,
    operation = function(g)
      local ts = g:selectCards({ from = g:cards({ player = "both", location = "monster", faceUp = true, filter = function(h) return true end }), min = 1, max = 1, title = "Select 1 monster to equip" })
      if truthy(#ts) then
        g:setFlag(g.card, "equip", ts[1].uid)
      else
        g:destroy(g.card)
      end
    end,
  }
  c:continuous{
    range = { "spell" },
    stat = "{ atk: (g, t) => 300 * g.monsters(g.player).length }",
    appliesTo = function(g, t) return (t.uid == g:flag(g.card, "equip")) end,
    description = "it gains stats based on the game state",
  }
  c:trigger{
    event = "left_field",
    range = { "spell" },
    mandatory = true,
    condition = function(g) return (truthy(g.event.card) and ((g.event.card.uid == g:flag(g.card, "equip")))) end,
    operation = function(g)
      g:destroy(g.card)
    end,
  }
end)
