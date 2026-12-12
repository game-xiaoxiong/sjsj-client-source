package control.mouse
{
   public interface IMIMoveAccept extends IMInteractive
   {
      
      function accept(param1:IMIMoveable) : void;
      
      function onPickUp(param1:IMIMoveable) : void;
      
      function onThrowAway(param1:IMIMoveable) : void;
      
      function onDoubleAccept(param1:IMIMoveable) : void;
      
      function onPickUpFinish(param1:IMIMoveable) : void;
   }
}

