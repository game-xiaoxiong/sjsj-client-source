package func.traveler.wash
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.traveler.TravelerControll;
   import ui.commonComponent.CommonProgressBar;
   import ui.prompt.PromptControl;
   import uiComponent.checkBox.CheckBoxProxy;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class TravelerAttrListItem
   {
      
      private var m_attrDes:Array = ["未知","气血","攻击","防御","命中","闪避","暴击","韧性"];
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcAttrType:MovieClip;
      
      private var m_mcAttrName:MovieClip;
      
      private var m_progressBar:CommonProgressBar;
      
      private var m_mcUp:MovieClip;
      
      private var m_mcDown:MovieClip;
      
      private var m_change:Boolean;
      
      private var m_txtAdd:F_label;
      
      private var m_txtAttr:F_label;
      
      private var _prop:int;
      
      private var m_checkBox:CheckBoxProxy;
      
      public function TravelerAttrListItem(param1:MovieClip, param2:int, param3:Boolean)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_change = param3;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtAttr = new F_label(m_content["fla_txtAttr"] as TextField);
         m_txtAttr.visible = false;
         m_txtAdd = new F_label(m_content["fla_addTxt"] as TextField);
         m_mcAttrType = m_content["fla_attrIcon"];
         m_mcAttrType.stop();
         m_mcAttrName = m_content["fla_attrName"];
         m_mcAttrName.stop();
         m_progressBar = new CommonProgressBar(m_content["fla_mcBar"],null,1,1,true);
         m_progressBar.initProgressBar(-142,0);
         m_mcUp = m_content["fla_attrUp"] as MovieClip;
         m_mcDown = m_content["fla_attrDown"] as MovieClip;
         var _loc1_:MovieClip = m_content["fla_checkBox"] as MovieClip;
         _loc1_.visible = !m_change;
         if(!m_change)
         {
            m_checkBox = new CheckBoxProxy(_loc1_);
            m_checkBox.select = false;
            m_checkBox.addEventListener("click",onCheckBoxClick);
         }
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         if(!TravelerControll.instance.checkPropLockStatus(_prop))
         {
            m_checkBox.select = false;
            PromptControl.getInstance().autoDestroyText("洗炼属性突破后开启");
            return;
         }
         TravelerControll.instance.setLockAttr(_prop,m_checkBox.select);
      }
      
      public function resetData(param1:int, param2:int) : void
      {
         _prop = param1;
         var _loc7_:int = param1 % 100;
         var _loc9_:int = 0;
         var _loc10_:int = param2;
         var _loc5_:int = 0;
         m_txtAdd.text = "";
         if(m_change)
         {
            _loc9_ = TravelerControll.instance.checkChangeValue(param1,_loc10_);
            if(_loc9_ < 0)
            {
               m_txtAdd.htmlText = "<font color=\'#ff0000\'>" + _loc9_ + "</font>";
            }
            else if(_loc9_ > 0)
            {
               m_txtAdd.htmlText = "<font color=\'#00ff00\'>+" + _loc9_ + "</font>";
            }
         }
         else
         {
            if(TravelerControll.instance.checkPropLockStatus(_prop))
            {
               m_checkBox.filter = null;
            }
            else
            {
               m_checkBox.filter = ColorTool.FILTER_GREY_COLOR;
            }
            m_checkBox.select = TravelerControll.instance.checkPropLockSelect(_prop);
         }
         m_mcUp.visible = m_change && _loc9_ > 0;
         m_mcDown.visible = m_change && _loc9_ < 0;
         m_mcAttrType.gotoAndStop(_loc7_);
         m_mcAttrName.gotoAndStop(_loc7_);
         var _loc3_:XML = TravelerControll.instance.getCostCfg(TravelerControll.instance.washProp,TravelerControll.instance.washCount);
         var _loc4_:Array = TravelerControll.instance.extractToNumberArr(String(_loc3_.@Cost).split(","));
         var _loc6_:XML = TravelerControll.instance.getRangeCfg(param1,_loc4_[1]);
         var _loc8_:Array = TravelerControll.instance.extractToNumberArr(String(_loc6_.@Value).split(","));
         _loc5_ = int(_loc8_[1]);
         m_progressBar.startTweenTo(_loc10_,_loc5_);
      }
   }
}

