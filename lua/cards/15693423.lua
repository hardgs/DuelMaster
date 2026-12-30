-- GENERATED from src/game/scripts/gen/15693423.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(15693423, "Evenly Matched", function(c)
  c:trigger{
    event = "battle_end",
    speed = 2,
    description = "At the end of the Battle Phase: your opponent banishes cards face-down until they control the same number as you.",
    condition = function(g) return (#g:cards({ player = g:opponentOf(g.player), location = { "monster", "spell", "field" } }) > #g:cards({ player = g.player, location = { "monster", "spell", "field" } })) end,
    operation = function(g)
      local mine = #g:cards({ player = g.player, location = { "monster", "spell", "field" } })
      local pool = g:cards({ player = g:opponentOf(g.player), location = { "monster", "spell", "field" } }).sort(function(a, b) return (b.atk - a.atk) end)
      while (#pool > mine) do
        g:banish(pool[1], { faceDown = true })
        pool = pool.slice(1)
      end
    end,
  }
end)
