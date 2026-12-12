package func.fashionRoom.extendFashionBag
{
   import control.mouse.IMIMovePanel;
   import control.mouse.IMIMoveable;
   import control.mouse.MouseControl;
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class OneExtendFashionBag extends EventDispatcher implements IMIMovePanel
   {
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_mcLevel:MovieClip;
      
      private var m_mcLevelUp:MovieClip;
      
      private var m_levelUpTip:F_itemTip;
      
      private var m_mcMask:MovieClip;
      
      private var m_textLevel:F_label;
      
      public function OneExtendFashionBag(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         this.m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_mcLevel = m_content["fla_mcLevel"] as MovieClip;
         m_mcLevelUp = m_content["fla_mcLevelUp"] as MovieClip;
         m_mcLevelUp.buttonMode = true;
         m_levelUpTip = new F_itemTip(m_mcLevelUp);
         m_levelUpTip.tipContent = "扩展时装背包升级";
         m_mcMask = m_content["fla_mcMask"] as MovieClip;
         m_textLevel = new F_label(m_mcLevel["fla_textLevel"] as TextField);
         this.m_content.addEventListener("mouseUp",onLevelUp);
      }
      
      private function onLevelUp(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         MouseControl.getInstance().onMouseUp(this);
         ExtendFashionBagControl.getInstance().openLevelUpPanel(this.m_index);
      }
      
      public function refresh() : void
      {
         var _loc2_:int = ExtendFashionBagControl.getInstance().status;
         var _loc1_:int = ExtendFashionBagControl.getInstance().getLevelByIndex(this.m_index);
         this.m_textLevel.text = _loc1_.toString();
         if(_loc1_ < 7)
         {
            this.m_mcLevelUp.visible = true;
         }
         else
         {
            this.m_mcLevelUp.visible = false;
         }
         if(_loc1_ <= 0)
         {
            this.m_mcMask.visible = true;
         }
         else
         {
            this.m_mcMask.visible = false;
         }
      }
      
      public function accept(param1:IMIMoveable) : void
      {
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
      }
      
      public function set enabled(param1:Boolean) : void
      {
      }
      
      public function get enabled() : Boolean
      {
         return true;
      }
   }
}

