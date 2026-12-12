package func.catchAGhost.ui
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class BombDangerPage4 extends CommonSubUI
   {
      
      private var NUM:int = 10;
      
      private var m_vecItem:Vector.<RecoveryItem>;
      
      public function BombDangerPage4(param1:MovieClip, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         super(param1,param2,param3);
         m_vecItem = new Vector.<RecoveryItem>();
         _loc4_ = 1;
         while(_loc4_ <= NUM)
         {
            if(m_content["fla_Item" + _loc4_])
            {
               m_vecItem.push(new RecoveryItem(m_content["fla_Item" + _loc4_],m_parentPanel,_loc4_));
            }
            _loc4_++;
         }
      }
      
      override public function abs_update() : void
      {
         var _loc1_:int = 0;
         super.abs_update();
         _loc1_ = 0;
         while(_loc1_ < m_vecItem.length)
         {
            m_vecItem[_loc1_].abs_update();
            _loc1_++;
         }
      }
   }
}

