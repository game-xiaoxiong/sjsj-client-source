package control.mouse
{
   import data.AbsIconData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   
   public interface IMIMoveable extends IMInteractive
   {
      
      function set moveable(param1:Boolean) : void;
      
      function get moveable() : Boolean;
      
      function set offsetX(param1:int) : void;
      
      function get offsetX() : int;
      
      function set offsetY(param1:int) : void;
      
      function get offsetY() : int;
      
      function set orgParent(param1:DisplayObjectContainer) : void;
      
      function get orgParent() : DisplayObjectContainer;
      
      function get moveProxy() : DisplayObject;
      
      function get self() : DisplayObject;
      
      function get absIconData() : AbsIconData;
      
      function set parentMoveAccept(param1:IMIMoveAccept) : void;
      
      function get parentMoveAccept() : IMIMoveAccept;
      
      function set toIndex(param1:int) : void;
      
      function get toIndex() : int;
      
      function set orgIndex(param1:int) : void;
      
      function get orgIndex() : int;
   }
}

