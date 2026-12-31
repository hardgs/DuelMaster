// GENERATED from 64327901.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_matches, kit_target } from '../kit.js';

export default defineCard(64327901, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "\"Goblin\" monsters you control gain 300 ATK for each \"Goblin\" monster you control.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["goblin"],
        kind: "monster",
      }, t, g));
    },
  });
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your Main Phase, you can Normal Summon 1 \"Goblin\" monster, in addition to your Normal Summon/Set. (You can only gain this effect once per turn.) You can target 2 \"Goblin\" monsters you control, then activate 1 of these effects; ● Make the Level of 1 of the monsters become the current Level of ",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["goblin"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Goblin Biker Grand Bash" });
