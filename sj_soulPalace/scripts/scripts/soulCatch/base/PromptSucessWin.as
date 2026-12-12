package soulCatch.base
{
   import cfg.constCFG;
   import control.load.ResetBitmap;
   import control.mouse.icon.AbsIcon;
   import control.tip.TipControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.CatchData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import module.StaticModule;
   import soulCatch.CatchDataModel;
   import soulCatch.CatchSelect;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGridSoul;
   import uiComponent.text.F_label;
   import uiComponent.text.F_textTimer;
   
   public class PromptSucessWin extends F_displayPlugin
   {
      
      private var m_window:MovieClip;
      
      private var m_soulSlot:F_absGridSoul;
      
      private var m_okBtn:F_button;
      
      private var m_contains:F_label;
      
      private var m_textCountDown:F_textTimer;
      
      private var m_callBack:Function;
      
      private var m_arrowsEffect:MovieClip;
      
      private var m_data:CatchData;
      
      private var m_isPopUp:Boolean;
      
      private var m_itemIndex:int;
      
      private var m_iconData:PropBaseData;
      
      private var m_itemIcon:AbsIcon;
      
      private var m_qualityIcon:ResetBitmap;
      
      public function PromptSucessWin(param1:MovieClip, param2:Function)
      {
         super(param1);
         this.m_window = param1;
         this.m_callBack = param2;
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.m_qualityIcon = new ResetBitmap();
         this.m_itemIcon = new AbsIcon(null,TipControl.getInstance());
         this.m_soulSlot = new F_absGridSoul(this.m_window["fla_mcSoulSlot"]);
         this.m_arrowsEffect = this.m_window["fla_mcEffectArrows"];
         this.m_okBtn = new F_button(this.m_window["fla_btnOK"]);
         this.m_contains = new F_label(this.m_window["fla_textPromptCatch"]);
         this.m_okBtn.addEventListener(MouseEvent.CLICK,this.onBtnClickHandler);
         this.m_soulSlot.addEventListener(MouseEvent.MOUSE_OVER,this.showTip);
         this.m_soulSlot.addEventListener(MouseEvent.MOUSE_OUT,this.hideTip);
         this.m_qualityIcon.x = this.m_window["fla_mcSoulSlot"].x - 50;
         this.m_qualityIcon.y = this.m_window["fla_mcSoulSlot"].y - 50;
         this.m_window.addChild(this.m_qualityIcon);
         this.m_arrowsEffect.stop();
      }
      
      public function update() : void
      {
         var _loc2_:Array = null;
         this.m_data = CatchSelect.m_soulSlotData;
         if(!this.m_data)
         {
            return;
         }
         var _loc1_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(this.m_data.itemId);
         if(!_loc1_)
         {
            return;
         }
         this.m_soulSlot.update(this.m_data);
         this.m_itemIndex = CatchDataModel.getInstance().itemIndex;
         if(this.m_itemIndex != -1)
         {
            this.m_iconData = StaticModule.dataBackpackControl.getProp(this.m_itemIndex);
            this.m_itemIcon.update(this.m_iconData);
            this.m_qualityIcon.getBitmapDataByStr(constCFG.getQualityIcon(this.m_iconData));
         }
         _loc2_ = this.m_data.Dialogue.split(";");
         this.m_contains.text = _loc1_.name + ": " + _loc2_[0];
      }
      
      private function showTip(param1:MouseEvent) : void
      {
         if(this.m_itemIndex == -1)
         {
            return;
         }
         TipControl.getInstance().showTip(this.m_itemIcon);
      }
      
      private function hideTip(param1:MouseEvent) : void
      {
         TipControl.getInstance().hideTip();
      }
      
      public function start() : void
      {
         this.m_arrowsEffect.play();
         this.m_isPopUp = true;
      }
      
      public function hide() : void
      {
         if(!this.m_isPopUp)
         {
            return;
         }
         this.m_isPopUp = false;
         this.m_arrowsEffect.stop();
         this.m_callBack();
      }
      
      private function onBtnClickHandler(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      private function onTimeOut(param1:Event) : void
      {
         this.hide();
      }
   }
}

