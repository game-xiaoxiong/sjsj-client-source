package ui.skin
{
   import flash.display.DisplayObject;
   import ui.base.UIFactory;
   import wx.component.StatelessType;
   import wx.skin.StatefulSkinBase;
   
   public class SoulDirSkin extends StatefulSkinBase
   {
      
      private var upState:DisplayObject;
      
      private var overState:DisplayObject;
      
      private var downState:DisplayObject;
      
      private var disabledState:DisplayObject;
      
      private var m_dir:int;
      
      public function SoulDirSkin(param1:int = 1)
      {
         super();
         this.m_dir = param1;
         this.init();
      }
      
      private function init() : void
      {
         if(this.m_dir == 1)
         {
            this.upState = UIFactory.getBitmap("SJ_Soul_Right_01");
            this.overState = UIFactory.getBitmap("SJ_Soul_Right_02");
            this.downState = UIFactory.getBitmap("SJ_Soul_Right_01");
         }
         else
         {
            this.upState = UIFactory.getBitmap("SJ_Soul_Left_01");
            this.overState = UIFactory.getBitmap("SJ_Soul_Left_02");
            this.downState = UIFactory.getBitmap("SJ_Soul_Left_01");
         }
         this.addChildren(this.upState,true);
         this.addChildren(this.overState,false);
         this.addChildren(this.downState,false);
      }
      
      private function addChildren(param1:DisplayObject, param2:Boolean) : void
      {
         param1.visible = param2;
         addChild(param1);
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:StatelessType) : void
      {
         var _loc4_:DisplayObject = null;
         super.updateDisplayList(param1,param2,param3);
         this.resetState();
         switch(param3)
         {
            case StatelessType.UP:
               _loc4_ = this.upState;
               break;
            case StatelessType.OVER:
               _loc4_ = this.overState;
               break;
            case StatelessType.DOWN:
               _loc4_ = this.downState;
               break;
            case StatelessType.DISABLED:
         }
         _loc4_.visible = true;
         _loc4_.width = param1;
         _loc4_.height = param2;
      }
      
      private function resetState() : void
      {
         this.upState.visible = false;
         this.overState.visible = false;
         this.downState.visible = false;
      }
   }
}

