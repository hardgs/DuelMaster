-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84962466, "Beast Rising", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Once per turn, you can remove from play 1 face-up Beast-Type or Beast-Warrior-Type monster you control to select 1 other face-up Beast-Type or Beast-Warrior-Type monster you control. The selected monster gains the original ATK of the monster removed from play for this effect.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
