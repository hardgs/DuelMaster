-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66092596, "Draco Awakening", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 monster from your Deck to your hand (\"True Draco\", \"True King\", \"Dracoslayer\" Pendulum, or \"Dracoverlord\" Pendulum). If a face-up \"True Draco\" or \"True King\" monster(s) you control is destroyed by battle or card effect and sent to the GY: You can target 1 o",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
