package newFunc.animalCamp
{
   import control.mouse.IMIMovePanel;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import control.mouse.icon.FactoryIcon;
   import control.prompt.PromptWindowControl;
   import control.tip.TipControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.checkBox.F_checkBoxGroup;
   
   public class AnimalCampAbandon implements IMIMovePanel
   {
      
      private var m_content:MovieClip;
      
      private var m_mcHolder:MovieClip;
      
      private var m_btnAbandon:SimpleButton;
      
      private var m_btnAbandonClose:SimpleButton;
      
      private var m_icon:AbsIconMove;
      
      private var m_btnProp:SimpleButton;
      
      private var m_sellProp:PropBaseData;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_batch:Boolean;
      
      private var m_selectQuality:int;
      
      private var m_alert:Boolean;
      
      private var m_enable:Boolean;
      
      public function AnimalCampAbandon(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         m_btnAbandonClose = m_content["fla_btnClose"] as SimpleButton;
         m_btnAbandonClose.addEventListener("click",onAbandonClose);
         m_mcHolder = m_content["fla_mcHolder"] as MovieClip;
         m_mcHolder.addEventListener("mouseUp",onMouseAbandonUp);
         m_mcHolder.addEventListener("mouseDown",onMouseAbandonDown);
         m_btnAbandon = m_content["fla_btnAbandon"] as SimpleButton;
         m_btnAbandon.addEventListener("click",onConfirm);
         m_btnProp = m_content["fla_btnProp"] as SimpleButton;
         m_btnProp.addEventListener("click",onUp);
         m_btnProp.visible = false;
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_checkboxGroup.pushCheckBoxMc(m_content["fla_mcBatch"]["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         m_specIdList = [];
         var _loc2_:Array = [];
         if(this.m_selectQuality == this.m_checkboxGroup.firstSelectedItem())
         {
            this.m_checkboxGroup.cleanSelected();
         }
         else
         {
            _loc2_ = m_checkboxGroup.getSelectedArr();
            if(_loc2_.length > 0)
            {
               if(this.m_sellProp)
               {
                  this.updateIcon(null);
               }
            }
            this.m_selectQuality = this.m_checkboxGroup.firstSelectedItem();
         }
         m_btnAbandon.enabled = _loc2_.length > 0;
         m_batch = _loc2_.length > 0;
         this.m_selectQuality = this.m_checkboxGroup.firstSelectedItem();
      }
      
      private function onUp(param1:MouseEvent) : void
      {
         AnimalCampSend.requestBeastQualification(int(m_sellProp.specId));
         updateIcon(null);
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         var _beastList:Array;
         var _batchList:Array;
         var _list:Array;
         var _quality:int;
         var _beast:PropBaseData;
         var i:int;
         var j:int;
         var _msg:String;
         var _prompt:PromptMsgCanCallBack;
         var onCheckBoxCallBack:*;
         var evt:MouseEvent = param1;
         if(this.m_batch)
         {
            _beastList = AnimalCampDataControl.getInstance().g_beastBag;
            _batchList = m_checkboxGroup.getSelectedArr();
            _list = [];
            i = 0;
            while(i < _batchList.length)
            {
               _quality = _batchList[i] + 1;
               j = 0;
               while(j < _beastList.length)
               {
                  _beast = _beastList[j];
                  if(_beast.quality == _quality)
                  {
                     _list.push(int(_beast.specId));
                  }
                  j = j + 1;
               }
               i = i + 1;
            }
            if(_list.length == 0)
            {
               PromptControl.getInstance().autoDestroyText("背包中没有符合可以丢弃的天命兽");
               return;
            }
            AnimalCampSend.requestBeastBagAbandon(_list);
         }
         else
         {
            onCheckBoxCallBack = function(param1:Boolean):void
            {
               m_alert = param1;
            };
            if(!m_sellProp)
            {
               PromptControl.getInstance().autoDestroyText("选择需要丢弃的天命兽");
               return;
            }
            if(!m_alert && m_sellProp.beastAbility > 15)
            {
               if(m_sellProp.beastAbility == 20 && (m_sellProp.id == 620011 || m_sellProp.id == 620021 || m_sellProp.id == 620031 || m_sellProp.id == 620012 || m_sellProp.id == 620033 || m_sellProp.id == 620022 || m_sellProp.id == 620013 || m_sellProp.id == 620032 || m_sellProp.id == 620023))
               {
                  _msg = "当前为20资质天命兽，确定要丢弃，丢弃可获得<font color=\'#ff0063\'>异兽核心*100</font>";
                  _prompt = new PromptMsgCanCallBack(_msg,"系统提示",4,doAbandon);
                  _prompt.noCallBack = cancelAbandon;
                  PromptWindowControl.getInstance().prompt(_prompt);
               }
               else
               {
                  _msg = "当前为橙色品质天命兽，确定要丢弃？";
                  _prompt = new PromptMsgCanCallBack(_msg,"系统提示",4,doAbandon);
                  _prompt.checkLabel = "本次登录不再提示";
                  _prompt.checkBoxCallBack = onCheckBoxCallBack;
                  _prompt.noCallBack = cancelAbandon;
                  PromptWindowControl.getInstance().prompt(_prompt);
               }
            }
            else
            {
               doAbandon();
            }
         }
      }
      
      private function doAbandon() : void
      {
         AnimalCampSend.requestBeastBagAbandon([int(m_sellProp.specId)]);
         updateIcon(null);
      }
      
      private function cancelAbandon() : void
      {
         updateIcon(null);
      }
      
      private function onAbandonClose(param1:MouseEvent) : void
      {
         m_content.visible = false;
         clear();
      }
      
      private function onMouseAbandonUp(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function onMouseAbandonDown(param1:MouseEvent) : void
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
         if(m_batch)
         {
            PromptControl.getInstance().autoDestroyText("已选批量丢弃");
            return;
         }
         var _loc2_:PropBaseData = (param1 as AbsIconMove).absIconData as PropBaseData;
         updateIcon(_loc2_);
      }
      
      private function updateIcon(param1:PropBaseData) : void
      {
         if(GameData.g_goodsList.getCountByItemId(640001) > 0)
         {
            m_btnProp.visible = true;
         }
         else
         {
            m_btnProp.visible = false;
         }
         m_sellProp = param1;
         if(param1)
         {
            m_btnAbandon.enabled = true;
            if(m_icon)
            {
               m_icon.update(param1);
            }
            else
            {
               m_icon = FactoryIcon.getIconClassByType(param1,TipControl.getInstance());
               m_icon.orgParent = m_mcHolder;
               m_icon.parentMoveAccept = this;
               m_icon.x = 68;
               m_icon.y = 8;
            }
            if(!m_icon.parent)
            {
               m_mcHolder.addChild(m_icon);
            }
         }
         else
         {
            m_btnAbandon.enabled = false;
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
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

