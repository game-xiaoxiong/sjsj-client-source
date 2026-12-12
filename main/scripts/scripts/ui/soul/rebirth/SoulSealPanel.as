package ui.soul.rebirth
{
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class SoulSealPanel extends F_displayPlugin
   {
      
      private static const RESET_POINT_ITEM:int = 530012;
      
      private static const ATTR_PROP:Array = [101,0,102,103,106,0,107,104];
      
      private var m_content:MovieClip;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_txtPoint:F_label;
      
      private var m_btnSavePoint:SimpleButton;
      
      private var m_btnReset:SimpleButton;
      
      private var m_btnLottery:SimpleButton;
      
      private var m_sealGrid:Vector.<SoulSealGrid>;
      
      private var m_skillVec:Vector.<F_absGrid>;
      
      private var m_pointVec:Vector.<SoulAddPointGrid>;
      
      private var m_attrVect:Vector.<F_label>;
      
      private var m_equipVect:Vector.<F_label>;
      
      private var m_soulData:SoulSlotData;
      
      public function SoulSealPanel(param1:MovieClip)
      {
         super(param1);
         m_content = param1;
         initUI();
      }
      
      private function onResetClick(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:PropBaseData = null;
         var _loc2_:Boolean = false;
         _loc4_ = 0;
         while(_loc4_ < m_soulData.ball.soulAddPointList.length)
         {
            if(m_soulData.ball.soulAddPointList[_loc4_] > 0)
            {
               _loc2_ = true;
               break;
            }
            _loc4_++;
         }
         if(!_loc2_)
         {
            PromptControl.getInstance().autoDestroyText("当前还没有加点方案");
            return;
         }
         var _loc6_:int = DataBackpackControl.getInstance().getCountBySubType(530012);
         if(_loc6_ == 0)
         {
            _loc3_ = GameData.g_propList.getProp(530012);
            showPrompt(_loc3_,1);
            return;
         }
         var _loc7_:String = "确认需要重置当前的加点方案吗？";
         var _loc5_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc7_,"系统提示",4);
         _loc5_.yesLabel = "确认";
         _loc5_.noLabel = "取消";
         _loc5_.yesCallBack = doReset;
         PromptWindowControl.getInstance().prompt(_loc5_);
      }
      
      private function showPrompt(param1:PropBaseData, param2:int) : void
      {
         var _loc4_:String = "道具不足,需要" + param1.name;
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"系统提示",4);
         param1.curHeapNum = param2;
         _loc3_.pustProp(param1);
         _loc3_.yesLabel = "鬼酒兑换";
         _loc3_.noLabel = "确认";
         _loc3_.yesCallBack = openExchange;
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function doReset() : void
      {
         Send.sendSoulResetPoint();
      }
      
      private function openExchange() : void
      {
         SoulControl.getInstance().openSealLotteryPanel(4);
      }
      
      private function onSavePointClick(param1:MouseEvent) : void
      {
         if(SoulControl.getInstance().cacheAddPointList.length == 0)
         {
            PromptControl.getInstance().autoDestroyText("当前没有可保存的加点属性");
            return;
         }
         Send.sendSoulRebirthAddPoint(SoulControl.getInstance().cacheAddPointList);
      }
      
      private function onLotteryClick(param1:MouseEvent) : void
      {
         SoulControl.getInstance().openSealLotteryPanel();
      }
      
      protected function initUI() : void
      {
         var _loc2_:SoulSealGrid = null;
         var _loc1_:int = 0;
         var _loc3_:SoulAddPointGrid = null;
         _loc1_ = 0;
         m_btnHelp = m_content["fla_helpBtn"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 200;
         m_tip.tipContent = "1、普通攻击等级解锁6级 \n2、每条属性最高可加20点 \n3、加点后可以消耗道具进行重置";
         m_txtPoint = new F_label(m_content["fla_mcPoint"]["fla_txtPoint"]);
         m_btnSavePoint = m_content["fla_mcPoint"]["fla_btnSavePoint"] as SimpleButton;
         m_btnSavePoint.addEventListener("click",onSavePointClick);
         m_btnReset = m_content["fla_mcPoint"]["fla_btnReset"] as SimpleButton;
         m_btnReset.addEventListener("click",onResetClick);
         m_btnLottery = m_content["fla_btnLottery"] as SimpleButton;
         m_btnLottery.addEventListener("click",onLotteryClick);
         m_sealGrid = new Vector.<SoulSealGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            _loc2_ = new SoulSealGrid(m_content["fla_mcSealSkill"]["fla_mcSealItem" + _loc1_],_loc1_);
            m_sealGrid.push(_loc2_);
            _loc1_++;
         }
         m_pointVec = new Vector.<SoulAddPointGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            if(m_content["fla_mcPoint"]["fla_mcPoint" + _loc1_])
            {
               _loc3_ = new SoulAddPointGrid(m_content["fla_mcPoint"]["fla_mcPoint" + _loc1_],_loc1_);
               m_pointVec.push(_loc3_);
            }
            else
            {
               m_pointVec.push(null);
            }
            _loc1_++;
         }
         m_attrVect = new Vector.<F_label>();
         m_attrVect.push(new F_label(m_content["fla_mcPoint"]["fla_textSoulHp"]));
         m_attrVect.push(null);
         m_attrVect.push(new F_label(m_content["fla_mcPoint"]["fla_textAtk"]));
         m_attrVect.push(new F_label(m_content["fla_mcPoint"]["fla_textDef"]));
         m_attrVect.push(new F_label(m_content["fla_mcPoint"]["fla_textCritival"]));
         m_attrVect.push(null);
         m_attrVect.push(new F_label(m_content["fla_mcPoint"]["fla_textTen"]));
         m_attrVect.push(new F_label(m_content["fla_mcPoint"]["fla_textHit"]));
         m_equipVect = new Vector.<F_label>();
         m_equipVect.push(new F_label(m_content["fla_mcPoint"]["fla_textEquipHp"]));
         m_equipVect.push(null);
         m_equipVect.push(new F_label(m_content["fla_mcPoint"]["fla_textEquipAtk"]));
         m_equipVect.push(new F_label(m_content["fla_mcPoint"]["fla_textEquipDef"]));
         m_equipVect.push(new F_label(m_content["fla_mcPoint"]["fla_textEquipCritival"]));
         m_equipVect.push(null);
         m_equipVect.push(new F_label(m_content["fla_mcPoint"]["fla_textEquipTen"]));
         m_equipVect.push(new F_label(m_content["fla_mcPoint"]["fla_textEquipHit"]));
      }
      
      public function update() : void
      {
         m_soulData = SoulModel.getInstance().curShowSoul;
         if(m_soulData == null || m_soulData.ball == null)
         {
            return;
         }
         SoulControl.getInstance().cacheAddPoint = 0;
         SoulControl.getInstance().cacheAddPointList = [];
         updateAddPoint();
         this.updateSealGrid();
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      public function updatePointCount() : void
      {
         this.m_txtPoint.text = (m_soulData.ball.soulPoint - SoulControl.getInstance().cacheAddPoint).toString();
      }
      
      public function updateSealGrid() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = m_soulData.ball.soulSealList;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            m_sealGrid[_loc2_].setData(_loc1_[_loc2_ + 1]);
            _loc2_++;
         }
      }
      
      public function updateAddPoint(param1:Boolean = true) : void
      {
         this.updateFinalAttr(m_soulData);
         this.updatePointCount();
         if(param1)
         {
            this.updatePointList();
         }
      }
      
      public function updatePointList() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            if(m_pointVec[_loc1_])
            {
               m_pointVec[_loc1_].setData();
            }
            _loc1_++;
         }
      }
      
      private function updateFinalAttr(param1:SoulSlotData) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         SoulAttrCalculater.getInstance().calcAttr(param1.ball);
         _loc4_ = 0;
         while(_loc4_ <= 7)
         {
            if(m_attrVect[_loc4_])
            {
               m_attrVect[_loc4_].text = String(SoulAttrCalculater.getInstance().getFinalAttr(_loc4_) + getAddPointAttr(ATTR_PROP[_loc4_],SoulControl.getInstance().cacheAddPointList));
            }
            _loc4_++;
         }
         _loc2_ = 0;
         while(_loc2_ < m_equipVect.length)
         {
            if(m_equipVect[_loc2_])
            {
               _loc3_ = getAddPointAttr(ATTR_PROP[_loc2_],m_soulData.ball.soulAddPointList) + getAddPointAttr(ATTR_PROP[_loc2_],SoulControl.getInstance().cacheAddPointList);
               if(_loc3_ != 0)
               {
                  m_equipVect[_loc2_].text = "( +" + String(_loc3_) + " )";
               }
               else
               {
                  m_equipVect[_loc2_].text = "";
               }
            }
            _loc2_++;
         }
      }
      
      public function getAddPointAttr(param1:int, param2:Array) : int
      {
         var _loc3_:int = 0;
         if(param2 && param2.length > 0)
         {
            if(param2[param1])
            {
               _loc3_ = Math.floor(SoulModel.SOUL_ADD_POINT_RATE[SoulAttrCalculater.getInstance().getAttrKey(param1 % 100)] * param2[param1]);
            }
         }
         return _loc3_;
      }
   }
}

