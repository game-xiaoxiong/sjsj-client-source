package ui.backpack
{
   import control.mouse.IMIMovePanel;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import control.mouse.icon.FactoryIcon;
   import control.tip.TipControl;
   import data.propData.PropBaseData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.goods.Send;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class BackPackSellHint extends F_displayPlugin implements IMIMovePanel
   {
      
      private var m_txtPrice:F_label;
      
      private var m_btnConfirm:F_button;
      
      private var m_mcHolder:MovieClip;
      
      private var m_icon:AbsIconMove;
      
      private var m_bagType:int;
      
      private var m_sellProp:PropBaseData;
      
      private var m_enable:Boolean;
      
      public function BackPackSellHint(param1:DisplayObject, param2:int)
      {
         m_bagType = param2;
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_txtPrice = new F_label(m_displayObject["fla_txtPrice"] as TextField);
         m_btnConfirm = new F_button(m_displayObject["fla_btnSell"] as SimpleButton);
         m_btnConfirm.addEventListener("click",onConfirm);
         m_mcHolder = m_displayObject["fla_mcHolder"] as MovieClip;
         m_mcHolder.addEventListener("mouseUp",onMouseUp);
         m_mcHolder.addEventListener("mouseDown",onMouseDown);
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         Send.sendSell(m_bagType,m_sellProp.index,m_sellProp.curHeapNum);
         updateIcon(null);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         var _loc2_:IMInteractive = MouseControl.getInstance().getCurrentDragThing();
         if(_loc2_)
         {
            MouseControl.getInstance().onMouseUp(this);
         }
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc2_:PropBaseData = (param1 as AbsIconMove).absIconData as PropBaseData;
         if(BackpackControl.getInstance().checkCanSell(_loc2_))
         {
            updateIcon(_loc2_);
         }
         else
         {
            updateIcon(null);
         }
      }
      
      private function updateIcon(param1:PropBaseData) : void
      {
         m_sellProp = param1;
         if(param1)
         {
            m_txtPrice.text = "价格：" + param1.buyBack * param1.curHeapNum + "铜币";
            m_btnConfirm.enabled = true;
            if(m_icon)
            {
               m_icon.update(param1);
            }
            else
            {
               m_icon = FactoryIcon.getIconClassByType(param1,TipControl.getInstance());
               m_icon.orgParent = m_mcHolder;
               m_icon.parentMoveAccept = this;
               m_icon.x = 80;
               m_icon.y = 26;
            }
            if(!m_icon.parent)
            {
               m_mcHolder.addChild(m_icon);
            }
         }
         else
         {
            m_txtPrice.text = "";
            m_btnConfirm.enabled = false;
            if(m_icon && m_icon.parent)
            {
               m_icon.parent.removeChild(m_icon);
            }
         }
      }
      
      public function clear() : void
      {
         updateIcon(null);
         visible = false;
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
         trace("doubleAccept");
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
         trace("pickup");
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
         trace("pickupfinish");
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
         trace("throwAway");
      }
      
      public function get enabled() : Boolean
      {
         return m_enable;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         m_enable = param1;
      }
   }
}

