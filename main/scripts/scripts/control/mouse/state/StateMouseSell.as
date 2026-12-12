package control.mouse.state
{
   import control.data.DataBackpackControl;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.IconPackage;
   import data.propData.PropBaseData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.ui.Mouse;
   import ui.backpack.BackpackControl;
   import ui.backpack.PanelBackpack;
   import ui.base.UITools;
   
   public class StateMouseSell extends AbsStateMouse
   {
      
      private var m_sign:DisplayObject;
      
      public function StateMouseSell(param1:DisplayObjectContainer)
      {
         super(param1);
      }
      
      private function init() : void
      {
         this.m_sign = UITools.getBitmap("SJ_BackPack_SellIcon");
         this.m_sign.x = -5;
         this.m_sign.y = -5;
      }
      
      override public function enter() : void
      {
         if(!m_sign)
         {
            init();
         }
         Mouse.hide();
         m_mouseContainer.addChild(this.m_sign);
      }
      
      override public function onMouseDown(param1:IMInteractive) : void
      {
         var _loc2_:IconPackage = null;
         var _loc3_:PropBaseData = null;
         MouseControl.getInstance().switchState(MouseControl.getInstance().m_stateNormal);
         if(!param1)
         {
            return;
         }
         if(param1 is IMIMoveable)
         {
            if((param1 as IMIMoveable).parentMoveAccept is PanelBackpack)
            {
               if(param1 is IconPackage)
               {
                  _loc2_ = param1 as IconPackage;
                  _loc3_ = _loc2_.absIconData as PropBaseData;
                  if(DataBackpackControl.getInstance().validateCanSellBefore(_loc3_.index))
                  {
                     BackpackControl.getInstance().openWindowSell(_loc3_.index);
                     return;
                  }
               }
            }
         }
      }
      
      override public function onMouseUp(param1:IMInteractive) : void
      {
      }
      
      override public function onMouseClick(param1:IMInteractive) : void
      {
         MouseControl.getInstance().switchState(MouseControl.getInstance().m_stateNormal);
      }
      
      override public function exit() : void
      {
         super.exit();
         Mouse.show();
      }
      
      override public function isDragingSomeThing() : Boolean
      {
         return false;
      }
   }
}

