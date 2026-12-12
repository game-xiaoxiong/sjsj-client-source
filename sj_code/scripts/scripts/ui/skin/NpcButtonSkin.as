package ui.skin
{
   import flash.display.Bitmap;
   import ui.base.UIFactory;
   import wx.component.StatelessType;
   import wx.skin.StatefulSkinBase;
   
   public class NpcButtonSkin extends StatefulSkinBase
   {
      
      private var m_backGround:Bitmap;
      
      public function NpcButtonSkin()
      {
         super();
         this.m_backGround = UIFactory.getBitmap("SJ_NPCChat_BtnSelected");
         this.m_backGround.visible = false;
         this.addChild(this.m_backGround);
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:StatelessType) : void
      {
         super.updateDisplayList(param1,param2,param3);
         switch(param3)
         {
            case StatelessType.UP:
               this.upState(param1,param2);
               break;
            case StatelessType.OVER:
               this.overState(param1,param2);
               break;
            case StatelessType.DOWN:
            case StatelessType.DISABLED:
               break;
            case StatelessType.SELECTED_UP:
               this.overState(param1,param2);
               break;
            case StatelessType.SELECTED_OVER:
            case StatelessType.SELECTED_DOWN:
            case StatelessType.SELECTED_DISABLED:
         }
      }
      
      private function overState(param1:int, param2:int) : void
      {
         this.m_backGround.visible = true;
         this.m_backGround.width = param1;
      }
      
      private function upState(param1:int, param2:int) : void
      {
         this.m_backGround.visible = false;
      }
   }
}

