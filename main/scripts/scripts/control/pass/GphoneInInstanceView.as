package control.pass
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.data.DataSkillControl;
   import control.map.MapControl;
   import control.map.MapTransportControl;
   import control.player.RoleMonsterControl;
   import control.sceneAnimation.SceneAnimationControl;
   import data.AbsIconData;
   import data.BuffData;
   import data.map.MapData;
   import data.passData.DamageData;
   import data.passData.PassFollowData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.desperatePass.DesperatePassControl;
   import func.desperatePass.DesperatePassScoreItem;
   import newFunc.thousandTower.ThousandTowerControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class GphoneInInstanceView extends Sprite
   {
      
      private const ITEM_NUM:int = 4;
      
      private const HOURGLASS_NUM:int = 6;
      
      private const HOURGLASS_TIME:int = 60;
      
      private var m_mainView:MovieClip;
      
      private var m_mainViewNormal:MovieClip;
      
      private var m_mainViewRace:MovieClip;
      
      private var m_mainViewDesperate:MovieClip;
      
      private var m_showType:int = -1;
      
      private var m_tfInstanceName:F_label;
      
      private var m_tfBoss:F_label;
      
      private var m_tfXiaoGuai:F_label;
      
      private var m_tfTime:F_label;
      
      private var m_tfLianJi:F_label;
      
      private var m_damageRank:Array;
      
      private var m_damageDesperateRank:Array;
      
      private var m_vecHourGlass:Vector.<MovieClip>;
      
      public var m_btnExit:F_button;
      
      private var m_mcTDInfo:MovieClip;
      
      private var m_textRestTime:F_label;
      
      private var m_textNextDescribe:F_label;
      
      private var m_textRestTimeX:int;
      
      private var canShowTextRestTime:Boolean;
      
      private var m_currentShowWave:int = -1;
      
      private var m_gridBuffLvVec:Vector.<F_absGrid>;
      
      private var m_mcBuffLvVec:Vector.<MovieClip>;
      
      private var m_data:Array;
      
      private var m_desperateLv:F_label;
      
      private var m_desperateLeftTime:F_label;
      
      private var m_mcExpProgress:MovieClip;
      
      public function GphoneInInstanceView()
      {
         super();
      }
      
      private function RemoveOldPanel() : void
      {
         if(m_mainView && m_mainView.parent)
         {
            m_mainView.parent.removeChild(m_mainView);
         }
         if(m_mainViewRace && m_mainViewRace.parent)
         {
            m_mainViewRace.parent.removeChild(m_mainViewRace);
         }
         if(m_mainViewNormal && m_mainViewNormal.parent)
         {
            m_mainViewNormal.parent.removeChild(m_mainViewNormal);
         }
         if(m_mainViewDesperate && m_mainViewDesperate.parent)
         {
            m_mainViewDesperate.parent.removeChild(m_mainViewDesperate);
         }
      }
      
      private function initNormal() : void
      {
         if(m_btnExit)
         {
            m_btnExit.removeEventListener("click",onLeaveBtnClick);
         }
         RemoveOldPanel();
         m_mainViewNormal = Global.g_ResourcesManager.getResForDisObj("SJ_Instance_FollowView_Normal") as MovieClip;
         this.addChild(m_mainViewNormal);
         m_tfInstanceName = new F_label(m_mainViewNormal["fla_textInstanceName"]);
         m_tfBoss = new F_label(m_mainViewNormal["fla_textBoss"]);
         m_tfXiaoGuai = new F_label(m_mainViewNormal["fla_textMonster"]);
         m_tfTime = new F_label(m_mainViewNormal["fla_textTime"]);
         m_tfLianJi = new F_label(m_mainViewNormal["fla_textHit"]);
         m_mcTDInfo = m_mainViewNormal["fla_mcTDInfo"] as MovieClip;
         m_textRestTime = new F_label(m_mcTDInfo["fla_textRestTime"] as TextField);
         m_textRestTimeX = m_textRestTime.x;
         m_textNextDescribe = new F_label(m_mcTDInfo["fla_textNextDescribe"] as TextField);
         var _loc1_:int = DateManage.getInstance().getCheckedTime().time / 1000;
         if(_loc1_ > 1789053000)
         {
            canShowTextRestTime = true;
         }
         m_btnExit = new F_button(m_mainViewNormal["fla_btnExit"]);
         m_btnExit.addEventListener("click",onLeaveBtnClick);
      }
      
      private function initRace() : void
      {
         var _loc1_:int = 0;
         if(m_btnExit)
         {
            m_btnExit.removeEventListener("click",onLeaveBtnClick);
         }
         RemoveOldPanel();
         m_mainViewRace = Global.g_ResourcesManager.getResForDisObj("SJ_Instance_FollowView_Race") as MovieClip;
         this.addChild(m_mainViewRace);
         m_tfInstanceName = new F_label(m_mainViewRace["fla_textInstanceName"]);
         m_tfTime = new F_label(m_mainViewRace["fla_textTime"]);
         m_mcTDInfo = m_mainViewRace["fla_mcTDInfo"] as MovieClip;
         m_textRestTime = new F_label(m_mcTDInfo["fla_textRestTime"] as TextField);
         m_textNextDescribe = new F_label(m_mcTDInfo["fla_textNextDescribe"] as TextField);
         m_damageRank = [];
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_damageRank.push(new GphoneDamageRankItem(m_mainViewRace["fla_mcDPSInfo" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_btnExit = new F_button(m_mainViewRace["fla_btnExit"]);
         m_btnExit.addEventListener("click",onLeaveBtnClick);
         m_vecHourGlass = new Vector.<MovieClip>();
         _loc1_ = 1;
         while(_loc1_ <= 6 - 1)
         {
            m_vecHourGlass.push(m_mainViewRace["fla_mcHourGlass" + _loc1_]);
            _loc1_++;
         }
      }
      
      private function initDPS() : void
      {
         var _loc1_:int = 0;
         if(m_btnExit)
         {
            m_btnExit.removeEventListener("click",onLeaveBtnClick);
         }
         RemoveOldPanel();
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Instance_FollowView") as MovieClip;
         this.addChild(m_mainView);
         m_tfInstanceName = new F_label(m_mainView["fla_textInstanceName"]);
         m_tfTime = new F_label(m_mainView["fla_textTime"]);
         m_tfLianJi = new F_label(m_mainView["fla_textHit"]);
         m_mcTDInfo = m_mainView["fla_mcTDInfo"] as MovieClip;
         m_textRestTime = new F_label(m_mcTDInfo["fla_textRestTime"] as TextField);
         m_textNextDescribe = new F_label(m_mcTDInfo["fla_textNextDescribe"] as TextField);
         m_damageRank = [];
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_damageRank.push(new GphoneDamageRankItem(m_mainView["fla_mcDPSInfo" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_btnExit = new F_button(m_mainView["fla_btnExit"]);
         m_btnExit.addEventListener("click",onLeaveBtnClick);
      }
      
      private function initDesperatePass() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(m_btnExit)
         {
            m_btnExit.removeEventListener("click",onLeaveBtnClick);
         }
         RemoveOldPanel();
         m_mainViewDesperate = Global.g_ResourcesManager.getResForDisObj("SJ_DesperatePass_PassScore") as MovieClip;
         this.addChild(m_mainViewDesperate);
         m_tfInstanceName = new F_label(m_mainViewDesperate["fla_textInstanceName"]);
         m_tfTime = new F_label(m_mainViewDesperate["fla_textTime"]);
         m_mcTDInfo = m_mainViewDesperate["fla_mcTDInfo"] as MovieClip;
         m_textRestTime = new F_label(m_mcTDInfo["fla_textRestTime"] as TextField);
         m_textNextDescribe = new F_label(m_mcTDInfo["fla_textNextDescribe"] as TextField);
         m_damageDesperateRank = [];
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_damageDesperateRank.push(new DesperatePassScoreItem(m_mainViewDesperate["fla_mcDPSInfo" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_btnExit = new F_button(m_mainViewDesperate["fla_btnExit"]);
         m_btnExit.addEventListener("click",onLeaveBtnClick);
         m_gridBuffLvVec = new Vector.<F_absGrid>();
         m_mcBuffLvVec = new Vector.<MovieClip>();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_gridBuffLvVec.push(new F_absGrid(0,m_mainViewDesperate["fla_gridBuff" + _loc2_]));
            m_gridBuffLvVec[_loc2_].visible = false;
            m_mcBuffLvVec.push(m_mainViewDesperate["fla_mcBuffLv" + _loc2_]);
            m_mcBuffLvVec[_loc2_].visible = false;
            _loc2_++;
         }
         m_desperateLv = new F_label(m_mainViewDesperate["fla_txtLv"]);
         m_desperateLv.text = "";
         m_desperateLeftTime = new F_label(m_mainViewDesperate["fla_mcTime"]["fla_txtPassTime"]);
         m_desperateLeftTime.text = "";
         m_mcExpProgress = m_mainViewDesperate["fla_mcExpProgress"]["fla_mcPercentage"];
         m_mcExpProgress.gotoAndStop(1);
      }
      
      public function updateDesperateBuffData(param1:Array) : void
      {
         var _loc7_:int = 0;
         var _loc4_:BuffData = null;
         var _loc3_:AbsIconData = null;
         var _loc8_:TextField = null;
         m_data = param1;
         if(m_data.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < m_data.length)
            {
               _loc4_ = DataSkillControl.getInstance().readBuffCFG(m_data[_loc7_]);
               if(_loc4_ != null)
               {
                  _loc3_ = new AbsIconData();
                  _loc3_.icon = _loc4_.icon;
                  m_gridBuffLvVec[_loc7_].visible = true;
                  m_gridBuffLvVec[_loc7_].addOrUpdateIcon(_loc3_);
                  m_mcBuffLvVec[_loc7_].visible = true;
                  _loc8_ = m_mcBuffLvVec[_loc7_]["fla_txtLv"] as TextField;
                  _loc8_.text = m_data[_loc7_] % 10;
               }
               _loc7_++;
            }
         }
         var _loc6_:int = DesperatePassControl.getInstance().m_desperateLv;
         var _loc2_:int = DesperatePassControl.getInstance().m_desperateExp;
         m_desperateLv.text = "Lv." + _loc6_;
         var _loc5_:int = DesperatePassControl.getInstance().getCurrentExpPercentByLv(_loc6_,_loc2_);
         m_mcExpProgress.gotoAndStop(_loc5_);
         var _loc9_:int = PassControl.getInstance().follow.getRestTime();
         m_desperateLeftTime.text = DateManage.getInstance().getTimeEnd(_loc9_);
      }
      
      private function onLeaveBtnClick(param1:MouseEvent) : void
      {
         leaveInstance();
      }
      
      private function leaveInstance() : void
      {
         Global.g_LocalEvents.dispatchEvent(new GameEvent("GUIDE_EXIT_PASS"));
         Global.g_NetEvents.dispatchEvent(new GameEvent("gameLeaveInstance",1));
      }
      
      public function openInit(param1:int) : void
      {
         var _loc2_:MapData = MapControl.getInstance().mapData;
         if(!_loc2_)
         {
            return;
         }
         if(_loc2_.name == "绝境求生")
         {
            param1 = 4;
         }
         if(param1 != m_showType)
         {
            m_showType = param1;
            switch(m_showType - 1)
            {
               case 0:
                  initDPS();
                  break;
               case 1:
                  initRace();
                  break;
               case 3:
                  initDesperatePass();
                  break;
               default:
                  initNormal();
            }
         }
         updateName(_loc2_.name);
         if(_loc2_.name == "绝境求生")
         {
            updateDesperateRankList(PassControl.getInstance().follow.getDesperateRankDamageRank());
         }
         else
         {
            updateRankList(PassControl.getInstance().follow.getDamageRank());
         }
         if(_loc2_.isTDInstance)
         {
            m_mcTDInfo.visible = true;
         }
         else if(_loc2_.name.substr(0,5) == "轮回莲台第" && canShowTextRestTime)
         {
            this.m_textNextDescribe.text = "累计用时:";
            m_mcTDInfo.visible = true;
         }
         else
         {
            m_mcTDInfo.visible = false;
         }
      }
      
      public function updateRankList(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:DamageData = null;
         var _loc6_:GphoneDamageRankItem = null;
         var _loc2_:int = 0;
         if(!m_damageRank)
         {
            return;
         }
         if(param1["total"])
         {
            _loc3_ = int(param1["total"]);
         }
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc4_ = param1[_loc5_];
            _loc6_ = m_damageRank[_loc5_];
            if(_loc4_)
            {
               _loc2_ = _loc4_.damage;
               _loc6_.setValue(_loc4_.roleData.name,_loc2_,_loc3_);
            }
            else
            {
               _loc6_.setValue("",0,_loc3_);
            }
            _loc5_++;
         }
      }
      
      public function updateDesperateRankList(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:DamageData = null;
         var _loc7_:DesperatePassScoreItem = null;
         var _loc2_:int = 0;
         if(!m_damageDesperateRank)
         {
            return;
         }
         if(param1["total"])
         {
            _loc4_ = int(param1["total"]);
         }
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            _loc5_ = param1[_loc6_];
            _loc7_ = m_damageDesperateRank[_loc6_];
            if(_loc5_)
            {
               _loc2_ = _loc5_.rid;
               _loc7_.setValue(_loc2_,_loc5_.desperateDamage,_loc4_,_loc5_.kill,_loc5_.name);
            }
            else
            {
               _loc7_.setValue(0,0,0,0,"");
            }
            _loc6_++;
         }
         var _loc3_:Array = DesperatePassControl.getInstance().m_myBuff;
         this.updateDesperateBuffData(_loc3_);
      }
      
      public function updateTDInfo() : void
      {
         var _loc1_:MapData = MapControl.getInstance().mapData;
         if(!_loc1_)
         {
            return;
         }
         m_currentShowWave = -1;
         if(_loc1_.isTDInstance)
         {
            m_mcTDInfo.visible = true;
         }
         else if(_loc1_.name.substr(0,5) == "轮回莲台第" && canShowTextRestTime)
         {
            this.m_textNextDescribe.text = "累计用时:";
            m_mcTDInfo.visible = true;
         }
         else
         {
            m_mcTDInfo.visible = false;
         }
      }
      
      public function updateTDName(param1:int) : void
      {
         var _loc3_:MapData = MapControl.getInstance().mapData;
         if(!_loc3_)
         {
            return;
         }
         if(m_currentShowWave == param1)
         {
            return;
         }
         m_currentShowWave = param1;
         var _loc2_:String = param1 + "/" + _loc3_.TDMonsterWave + "\t" + _loc3_.name;
         if(param1 >= _loc3_.TDMonsterWave)
         {
            this.m_textNextDescribe.text = "最后一波";
         }
         else
         {
            this.m_textNextDescribe.text = "本波剩余时间:";
         }
         updateName(_loc2_);
      }
      
      public function updateTDTime(param1:int, param2:int) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         var _loc3_:MapData = MapControl.getInstance().mapData;
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:int = _loc3_.TDMonsterWave;
         if(param2 >= _loc4_)
         {
            this.m_textRestTime.text = "";
         }
         else
         {
            this.m_textRestTime.x = m_textRestTimeX;
            if(param1 > 10)
            {
               this.m_textRestTime.htmlText = "<font color=\'#ffffff\'>" + param1 + "</font>";
            }
            else
            {
               this.m_textRestTime.htmlText = "<font color=\'#ff0000\'>" + param1 + "</font>";
            }
         }
      }
      
      public function updateBoss(param1:String) : void
      {
         if(m_tfBoss)
         {
            m_tfBoss.text = param1;
         }
      }
      
      public function updateXiaoGuai(param1:String) : void
      {
         if(m_tfXiaoGuai)
         {
            m_tfXiaoGuai.text = param1;
         }
      }
      
      public function updateTime(param1:PassFollowData) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         if(ThousandTowerControl.getInstance().checkThousandTowerIsPop())
         {
            _loc6_ = param1.getThousandTowerPassRestTime();
            m_tfTime.text = _loc6_ + "秒";
            this.m_textRestTime.x = m_textRestTimeX - 30;
            this.m_textRestTime.htmlText = "<font color=\'#ffffff\'>" + param1.getThousandTowerPassExpendTime() + "秒</font>";
            if(_loc6_ <= 0)
            {
               this.leaveInstance();
            }
         }
         else
         {
            m_tfTime.text = param1.getExpendTime();
         }
         if(m_vecHourGlass && m_vecHourGlass.length > 0)
         {
            _loc2_ = int(param1.getExpendTime(true));
            _loc4_ = 60 * 6 - _loc2_;
            if(_loc4_ < 60)
            {
               _loc4_ = 60;
            }
            _loc3_ = _loc4_ / 60;
            _loc5_ = 1;
            while(_loc5_ <= m_vecHourGlass.length)
            {
               if(_loc5_ <= _loc3_)
               {
                  m_vecHourGlass[_loc5_ - 1].visible = true;
               }
               else
               {
                  m_vecHourGlass[_loc5_ - 1].visible = false;
               }
               _loc5_++;
            }
         }
      }
      
      public function updateLianJi(param1:String) : void
      {
         if(m_tfLianJi)
         {
            m_tfLianJi.text = param1;
         }
      }
      
      public function updateName(param1:String) : void
      {
         var _loc2_:Array = param1.split(" ");
         if(_loc2_.length == 1)
         {
            _loc2_[1] = "";
         }
         var _loc3_:String = String(_loc2_[0]).substr(0,String(_loc2_[0]).length - 2);
         var _loc4_:String = String(_loc2_[0]).substring(String(_loc2_[0]).length - 2);
         if(_loc4_ == "简单" || _loc4_ == "困难" || _loc4_ == "英雄" || _loc4_ == "无双")
         {
            m_tfInstanceName.htmlText = "<font color=\'#4CE1FF\'>" + _loc3_ + "</font><font color=\'#ff0000\'>" + _loc4_ + "</font> <font color=\'#4CE1FF\'>" + _loc2_[1] + "</font>";
         }
         else
         {
            m_tfInstanceName.htmlText = "<font color=\'#4CE1FF\'>" + _loc3_ + _loc4_ + "</font> <font color=\'#4CE1FF\'>" + _loc2_[1] + "</font>";
         }
      }
      
      public function setLeaveButtonVisible(param1:Boolean) : void
      {
         m_btnExit.visible = param1;
      }
      
      public function initFollow(param1:PassFollowData) : void
      {
         openInit(param1.getShowType());
         var _loc2_:MapData = MapControl.getInstance().mapData;
         if(_loc2_.name == "绝境求生")
         {
            resetDesperateData();
         }
         updateXiaoGuai("×" + param1.curKillMonster.toString());
         updateBoss("×" + param1.curKillBoss.toString());
         updateTime(param1);
      }
      
      private function resetDesperateData() : void
      {
         var _loc1_:int = 0;
         DesperatePassControl.getInstance().m_desperateLv = 0;
         DesperatePassControl.getInstance().m_desperateExp = 0;
         DesperatePassControl.getInstance().m_myBuff = [];
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            if(m_gridBuffLvVec[_loc1_])
            {
               m_gridBuffLvVec[_loc1_].visible = false;
               m_gridBuffLvVec[_loc1_].addOrUpdateIcon(null);
               m_mcBuffLvVec[_loc1_].visible = false;
            }
            _loc1_++;
         }
      }
      
      public function clear() : void
      {
         updateLianJi("");
      }
      
      public function onKill() : void
      {
         if(RoleMonsterControl.getInstance().allBossBeKilled())
         {
            if(staticCFG.currentFightArea == 4)
            {
               SceneAnimationControl.getInstance().addSlowDown();
            }
            else if(PassControl.getInstance().follow.passData.isMaze == 1)
            {
               if(!MapTransportControl.getInstance().hasAnyTransport())
               {
                  SceneAnimationControl.getInstance().addSlowDown();
               }
            }
            else if(PassControl.getInstance().follow.curKillBoss >= PassControl.getInstance().follow.allBoss)
            {
               if(!ThousandTowerControl.getInstance().checkThousandTowerIsPop())
               {
                  SceneAnimationControl.getInstance().addSlowDown();
               }
            }
         }
         updateXiaoGuai("×" + PassControl.getInstance().follow.curKillMonster.toString());
         updateBoss("×" + PassControl.getInstance().follow.curKillBoss.toString());
      }
      
      public function followTimer() : void
      {
         var _loc1_:MapData = MapControl.getInstance().mapData;
         updateTime(PassControl.getInstance().follow);
         if(_loc1_.name == "绝境求生")
         {
            updateDesperateRankList(PassControl.getInstance().follow.getDesperateRankDamageRank());
         }
         else
         {
            updateRankList(PassControl.getInstance().follow.getDamageRank());
         }
      }
   }
}

