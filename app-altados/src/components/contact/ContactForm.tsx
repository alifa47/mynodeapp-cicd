import styled from "@emotion/styled";
import { MdSend } from "react-icons/md";

function ContactForm() {
  return (
    <Wrapper>
      <h3>Discutons !</h3>
      <Form>
        <div className="name">
          <InputWrapper>
            <label htmlFor="firstname">Prénom</label>
            <input type="text" id="firstName" name="firstName" />
          </InputWrapper>
          <InputWrapper>
            <label htmlFor="lastname">Nom</label>
            <input type="text" name="lastname" />
          </InputWrapper>
        </div>
        <InputWrapper>
          <label htmlFor="entreprise">Entreprise</label>
          <input type="text" name="entreprise" />
        </InputWrapper>
        <InputWrapper>
          <label htmlFor="function">Fonction</label>
          <input type="text" name="function" />
        </InputWrapper>
        <InputWrapper>
          <label htmlFor="email">Email</label>
          <input type="email" name="email" />
        </InputWrapper>
        <InputWrapper>
          <label htmlFor="phone">Téléphone</label>
          <input type="text" name="phone" />
        </InputWrapper>
        <InputWrapper>
          <label htmlFor="message">Message</label>
          <Textarea name="message" />
        </InputWrapper>
        <Button type='submit'>Envoyer <MdSend/></Button>
      </Form>
    </Wrapper>
  );
}

export default ContactForm;

const Wrapper = styled.div`
  width: 60%;

  h3 {
    color: var(--caribbean-200);
    font-size: 2rem;
    margin-bottom: 2rem;
  }

  .name {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 40px;
  }
`;

const Form = styled.form``;

const InputWrapper = styled.div`
  display: flex;
  flex-direction: column;
  margin: 1rem 0;

  label {
    color: var(--caribbean-200);
    font-size: 1.5rem;
    font-weight: 200;
    margin: 0 1rem;
  }

  input {
    border: none;
    border-bottom: 1px solid var(--caribbean-200);
    background-color: inherit;
    color: var(--text-primary);
    padding: 0.5rem 1rem;
    font-size: 1.2rem;

    &:focus {
      outline: none;
    }
  }
`;

const Textarea = styled.textarea`
  border: none;
  border-bottom: 1px solid var(--caribbean-200);
  background-color: inherit;
  color: var(--text-primary);
  padding: 0.5rem 1rem;
  font-size: 1.2rem;
  height: 150px;
  resize: none;
  &:focus {
      /* border: 3px solid red; */
      outline: none;
    }
`;

const Button = styled.button`
display: flex;
align-items: center;
justify-content: center;
gap: 10px;
background-color: inherit;
padding: 0.5rem 1rem;
margin: 2rem 1rem;
border: 1px solid var(--caribbean-200);
color: var(--caribbean-200);
font-size: 1.5rem;
transition: var(--transition);

&:hover {
  background-color: var(--caribbean-200);
  color: var(--text-secondary);
}
`
