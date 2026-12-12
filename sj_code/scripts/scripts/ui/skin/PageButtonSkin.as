package ui.skin
{
   import flash.display.DisplayObject;
   import ui.base.UIFactory;
   import wx.component.StatelessType;
   import wx.skin.StatefulSkinBase;
   
   public class PageButtonSkin extends StatefulSkinBase
   {
      
      public static const PREV_BTN:int = 1;
      
      public static const NEXT_BTN:int = 2;
      
      private var upState:DisplayObject;
      
      private var overState:DisplayObject;
      
      private var downState:DisplayObject;
      
      public function PageButtonSkin(param1:int)
      {
         super();
         this.init(param1);
      }
      
      private function init(param1:int) : void
      {
         if(param1 == NEXT_BTN)
         {
            this.upState = UIFactory.getBitmap("SelectServer_NextPage_Up");
            this.overState = UIFactory.getBitmap("SelectServer_NextPage_Over");
            this.downState = UIFactory.getBitmap("SelectServer_NextPage_Up");
         }
         else if(param1 == PREV_BTN)
         {
            this.upState = UIFactory.getBitmap("SelectServer_PrePage_Up");
            this.overState = UIFactory.getBitmap("SelectServer_PrePage_Over");
            this.downState = UIFactory.getBitmap("SelectServer_PrePage_Up");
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

