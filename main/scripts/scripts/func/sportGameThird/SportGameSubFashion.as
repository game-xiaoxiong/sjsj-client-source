package func.sportGameThird
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import ui.shop.ShopControl;
   import wx.core.UIComponent;
   
   public class SportGameSubFashion extends CommonSubUI
   {
      
      private var m_mallItemArr:Array = [524,525];
      
      private var m_btnVec:Vector.<SimpleButton>;
      
      public function SportGameSubFashion(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnVec = new Vector.<SimpleButton>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_btnVec.push(m_content["fla_btn" + _loc1_]);
            m_btnVec[_loc1_ - 1].addEventListener("click",onMouseClick);
            _loc1_++;
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnVec.indexOf(SimpleButton(param1.currentTarget));
         ShopControl.getInstance().openBuyItemWindowByIndex(m_mallItemArr[_loc2_]);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

