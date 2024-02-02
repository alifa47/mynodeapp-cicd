import { type FC } from "react";
import styled from "@emotion/styled";

import { LuFlashlight } from "react-icons/lu";
import { LuFlashlightOff } from "react-icons/lu";

type ToggleSwitchProps = {
  isEcoMode: boolean;
};

const ToggleSwitch: FC<ToggleSwitchProps> = ({ isEcoMode }) => {
  return (
    <Switch onClick={() => {}} id="eco-mode">
      {isEcoMode ? <LuFlashlightOff /> : <LuFlashlight />}
    </Switch>
  );
};

export default ToggleSwitch;

const Switch = styled.div`
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 0.6rem;
  border-radius: 50%;
  color: var(--caribbean-200);
  background-color: transparent;
  font-size: 2rem;
  border: 1px solid var(--tranparent);
  cursor: pointer;
  transition: var(--transition);

  &:hover {
    background-color: rgba(255, 255, 255, 0.2);
  }
`;
