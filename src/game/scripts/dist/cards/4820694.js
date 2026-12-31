// GENERATED from 4820694.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(4820694, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your End Phase: You can target 2 \"Constellar\" Xyz Monsters you control that have Xyz Material; detach all Xyz Materials from both Xyz Monsters, and if you do, halve your opponent's LP.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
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
          names: ["constellar"],
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Standby Phase: You can target 1 \"Constellar\" Xyz Monster you control and 1 \"Constellar\" monster in your Graveyard; attach that monster from the Graveyard to that Xyz Monster as an Xyz Material.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["constellar"],
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Constellar Tempest" });
