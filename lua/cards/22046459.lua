-- GENERATED from src/game/scripts/gen/22046459.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(22046459, "Megamorph", function(c)
  c:activate{
    description = "Equip to 1 face-up monster. It gains stats.",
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
    stat = { atk = 0, def = 0 },
    appliesTo = function(g, t) return (t.uid == g:flag(g.card, "equip")) end,
    description = "It gains stats.",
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
  c:continuous{
    range = { "spell" },
    stat = { atk = function(g, t)
      if (g:lp(g.player) < g:lp(g:opponentOf(g.player))) then
        return t.baseAtk
      else
        return ((g:lp(g.player) > g:lp(g:opponentOf(g.player))) and (-math.floor((t.baseAtk / 2))) or 0)
      end
    end },
    appliesTo = function(g, t) return (t.uid == g:flag(g.card, "equip")) end,
    description = "Your LP lower: ATK becomes double its original. Your LP higher: ATK becomes half its original.",
  }
end)
