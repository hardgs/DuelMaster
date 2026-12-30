-- GENERATED from src/game/scripts/gen/49238328.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(49238328, "Pot of Extravagance", function(c)
  c:activate{
    description = "Banish 6 random face-down cards from your Extra Deck; draw 2 cards.",
    condition = function(g) return ((#g:extraDeck(g.player) >= 6) and g:canDraw(g.player, 2)) end,
    operation = function(g)
      local ex = aconcat(g:extraDeck(g.player))
      local take = {  }
      local i = 0
      while truthy(((i < 6) and #ex)) do
        take.push(ex.splice(g:random(#ex), 1)[1])
        i = i + 1
      end
      g:banish(take, { faceDown = true })
      g:draw(g.player, math.floor((6 / 3)))
    end,
  }
end)
