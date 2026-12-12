package control.mouse
{
   public interface IMIMoveAcceptGrid extends IMIMoveAccept
   {
      
      function set parentMoveAccept(param1:IMIMoveAccept) : void;
      
      function get parentMoveAccept() : IMIMoveAccept;
      
      function get gridID() : int;
   }
}

