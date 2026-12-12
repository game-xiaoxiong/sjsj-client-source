package func.chuochuowo.changeEnhance
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.goods.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.newSoulSkill.EnhanceDictIcon;
   import ui.newSoulSkill.SkillPanelData;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.newSoulSkill.SoulSkillEnhanceSlotItem;
   import ui.newSoulSkill.SoulSkillSlotView;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class ChangeEnhancePanel extends CommonWindow
   {
      
      private static const ITEM_NUM:int = 3;
      
      private static const ATTR:Array = [["MAX_HP",100,"气血",1],["ATK",102,"攻击",2],["DEF",103,"防御",3],["CRITICAL",104,"暴击",4],["PARRY",105,"闪避",5],["TEN",106,"坚韧",6],["HIT",107,"命中",7]];
      
      private static var FONT_COLOR:Array = ["#000000","#000000","#00FF00","#29C5FF","#9900FF","#FF6600","#FF6600","#FF6600"];
      
      private static var FONT_QUALITY:Array = ["","普通","精琢","无暇","绝伦","完美1星","完美2星","完美3星"];
      
      private var m_selectedSlot:int;
      
      private var m_slotData:SoulSlotData;
      
      private var m_skillData:SkillPanelData;
      
      private var m_allInfoArr:Array = [];
      
      private var m_mcSoulView:SoulSkillSlotView;
      
      private var m_enhanceSlotVec:Vector.<SoulSkillEnhanceSlotItem>;
      
      private var m_currentSlot:MovieClip;
      
      private var m_currentSkillStar:MovieClip;
      
      private var m_currentSkillEff:MovieClip;
      
      private var m_currentSkillSlot:MovieClip;
      
      private var m_currentSkillIcon:MovieClip;
      
      private var m_currentIcon:EnhanceDictIcon;
      
      private var m_qualityType:int;
      
      private var m_ciTiaoId:int;
      
      private var m_textSoulName:F_label;
      
      private var m_btnTip:F_itemTip;
      
      private var m_btnRepalce:SimpleButton;
      
      private var m_shiningVec:Vector.<MovieClip>;
      
      private var item:PropBaseData;
      
      public function ChangeEnhancePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 270;
         m_selectedSlot = GameData.me.slotID;
         m_mcSoulView = new SoulSkillSlotView(m_mainView["fla_mcSoulView"] as MovieClip,slotClickHandler);
         m_enhanceSlotVec = new Vector.<SoulSkillEnhanceSlotItem>();
         m_shiningVec = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_enhanceSlotVec.push(new SoulSkillEnhanceSlotItem(m_mainView["fla_mcSkillEnhaceSlot" + _loc1_],_loc1_ + 1));
            m_shiningVec.push(m_mainView["fla_mcShining" + _loc1_]);
            m_shiningVec[_loc1_].visible = false;
            _loc1_++;
         }
         m_currentSlot = m_mainView["fla_mcCurrentSlot"];
         m_currentSkillStar = m_currentSlot["fla_currentSkillStar"];
         m_currentSkillStar.gotoAndStop(1);
         m_currentSkillStar.visible = false;
         m_currentSkillEff = m_currentSlot["fla_currentSkillEffect"];
         m_currentSkillEff.gotoAndStop(1);
         m_currentSkillSlot = m_currentSlot["fla_currentSkillSlot"];
         m_currentSkillSlot.gotoAndStop(1);
         m_currentIcon = new EnhanceDictIcon();
         m_currentSkillIcon = m_currentSlot["fla_currentSkillCiTiao"];
         m_currentSkillIcon.x = 355;
         m_currentSkillIcon.y = 215;
         m_currentSkillIcon.addChild(m_currentIcon);
         m_textSoulName = new F_label(m_mainView["fla_textSoulName"] as TextField);
         m_btnTip = new F_itemTip(m_mainView["fla_btnHelp"]);
         m_btnTip.tipWidth = 320;
         m_btnTip.tipContent = "<font color=\'#00FF00\'>说明：</font>\n<font color=\'#FFFF00\'>1、</font>破军类型词条只能选择U键位，抵御类型词条可选择I或O键位\n\n<font color=\'#FFFF00\'>2、</font>词条品质分为普通、精琢、无暇、绝伦、完美1星、完美2星、完美3星\n";
         m_btnRepalce = m_mainView["fla_btnReplace"];
         m_btnRepalce.addEventListener("click",onReplaceClick);
         this.update();
      }
      
      private function onReplaceClick(param1:MouseEvent) : void
      {
         var _selectCiTiaoName:String;
         var _selectCiTiaoQualityName:String;
         var _fontColor:String;
         var _ciTiaoName:String;
         var _ciTiaoQualityName:String;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var onGo:* = function():void
         {
            Send.useSoulChoose(ChangeEnhanceControl.getInstance().m_item.index,m_selectedSlot,SoulSkillControl.getInstance().m_skillPanelData.enhanceSkillSlot);
         };
         if(this.getAttrType())
         {
            if(this.isBetterQuality())
            {
               _selectCiTiaoName = SoulSkillControl.getInstance().getCiTiaoById(m_allInfoArr[m_skillData.enhanceSkillSlot - 1][0]);
               _selectCiTiaoQualityName = FONT_QUALITY[m_allInfoArr[m_skillData.enhanceSkillSlot - 1][1]];
               _fontColor = FONT_COLOR[m_qualityType];
               _ciTiaoName = SoulSkillControl.getInstance().getCiTiaoById(m_ciTiaoId);
               _ciTiaoQualityName = FONT_QUALITY[m_qualityType];
               if(m_allInfoArr[m_skillData.enhanceSkillSlot - 1][0] == 0)
               {
                  _prompt = new PromptMsgCanCallBack("确定将该孔位的词条替换为【<font color=\'" + _fontColor + "\'>" + _ciTiaoName + "-" + _ciTiaoQualityName + "</font>】？","提示",2,onGo);
               }
               else
               {
                  _prompt = new PromptMsgCanCallBack("确定将该孔位的词条【<font color=\'" + FONT_COLOR[m_allInfoArr[m_skillData.enhanceSkillSlot - 1][1]] + "\'>" + _selectCiTiaoName + "-" + _selectCiTiaoQualityName + "</font>】替换为【<font color=\'" + _fontColor + "\'>" + _ciTiaoName + "-" + _ciTiaoQualityName + "</font>】？","提示",2,onGo);
               }
               PromptWindowControl.getInstance().prompt(_prompt);
            }
            else
            {
               _prompt = new PromptMsgCanCallBack("不能替换为低品质词条","提示",3);
               PromptWindowControl.getInstance().prompt(_prompt);
            }
         }
         else
         {
            _prompt = new PromptMsgCanCallBack("选择的孔位类型不符合","提示",3);
            _prompt.tipContent = "tips:当前孔位只能替换" + this.updateCiTiaoType() + "类型的词条";
            PromptWindowControl.getInstance().prompt(_prompt);
         }
      }
      
      private function slotClickHandler(param1:int) : void
      {
         SoulSkillControl.getInstance().changeSlot(param1);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_skillData = SoulSkillControl.getInstance().m_skillPanelData;
         if(SoulSkillControl.getInstance().m_skillPanelData.slot != 0)
         {
            m_selectedSlot = SoulSkillControl.getInstance().m_skillPanelData.slot;
         }
         m_slotData = SoulModel.getInstance().getSoul(m_selectedSlot);
         m_allInfoArr = m_slotData.ball.soulSkillEnhanceInfoList;
         m_textSoulName.text = m_slotData.ball.name;
         m_mcSoulView.update(m_selectedSlot);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_enhanceSlotVec[_loc2_].setData(m_skillData.enhanceSkillSlot);
            m_enhanceSlotVec[_loc2_].update(m_allInfoArr[_loc2_]);
            _loc2_++;
         }
         item = ChangeEnhanceControl.getInstance().m_item;
         var _loc6_:PropFitData = GameData.g_propList.getProp(item.id) as PropFitData;
         var _loc3_:Array = _loc6_.descString;
         var _loc5_:String = _loc3_[0];
         var _loc7_:Array = _loc5_.split(",");
         m_ciTiaoId = Number(_loc7_[0]);
         m_qualityType = Number(_loc7_[1]);
         m_currentSkillStar.visible = m_qualityType >= 5;
         m_currentSkillStar.gotoAndStop(m_qualityType - 4);
         m_currentSkillEff.gotoAndStop(m_qualityType);
         var _loc8_:int = SoulSkillControl.getInstance().m_skillPanelData.enhanceSkillSlot;
         m_currentSkillSlot.gotoAndStop(_loc8_);
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_shiningVec[_loc4_].visible = false;
            _loc4_++;
         }
         m_shiningVec[_loc8_ - 1].visible = true;
         var _loc9_:Array = m_allInfoArr[m_skillData.enhanceSkillSlot - 1];
         var _loc1_:Array = [Number(_loc7_[0]),Number(_loc7_[1]),this.getAttrId(_loc7_[2])];
         m_currentIcon.clear();
         m_currentIcon.setCurrentData(_loc9_,5);
         m_currentIcon.update(_loc1_,5);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChangeSoulSkillEnhance";
         mainViewClass = "ChangeEnhancePanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function getAttrType() : Boolean
      {
         var _loc1_:Array = SoulSkillControl.getInstance().getKeySolt(m_ciTiaoId);
         var _loc2_:int = SoulSkillControl.getInstance().m_skillPanelData.enhanceSkillSlot;
         if(_loc1_[0] == _loc2_ || _loc1_[1] == _loc2_)
         {
            return true;
         }
         return false;
      }
      
      private function isBetterQuality() : Boolean
      {
         var _loc1_:int = int(m_allInfoArr[m_skillData.enhanceSkillSlot - 1][1]);
         var _loc2_:int = m_qualityType;
         if(_loc2_ >= _loc1_)
         {
            return true;
         }
         return false;
      }
      
      private function updateCiTiaoType() : String
      {
         var _loc1_:Array = SoulSkillControl.getInstance().getKeySolt(m_ciTiaoId);
         var _loc2_:String = "抵御";
         if(_loc1_[0] != 1)
         {
            return "破军";
         }
         return _loc2_;
      }
      
      private function getAttrId(param1:String) : Number
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            if(ATTR[_loc2_][0] == param1)
            {
               return ATTR[_loc2_][1];
            }
            _loc2_++;
         }
         return 0;
      }
   }
}

