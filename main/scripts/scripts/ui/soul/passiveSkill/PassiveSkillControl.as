package ui.soul.passiveSkill
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import net.protocol.passiveskill.Send;
   import ui.newSoulSkill.SoulSkillControl;
   import utils.DateManage;
   
   public class PassiveSkillControl implements ITween
   {
      
      private static var g_instance:PassiveSkillControl;
      
      public static const SOUL_ID:Array = [10071,10033,10088,10076,10031,10070,10024,10152,10064,10046,10032,10028,10127,10084,10096,10086,10102,10069,10036,10151,10038,10065,10040,10047,10052,10103,10044,10075,10020,10153,10104,10177];
      
      public static const SOUL_NAME:Array = ["","ZhouYu","MaYunLu","YuanShao","SunQuan","ZhangJiao","PangTong","WangYi","ZhenFu","ZhangZhao","SunCe","LiuShan","ChengPu","LvLingQi","CaoCaoMa","HuaTuo","HuaMan","GuoHuai","HuangGai","XunYu","LuXun","CaoZhi","XiaoQiao","BuLianShi","XiaHouDun","HuangYueYing","LuSu","ZhuRong","ZhangBao","YangXiu","ZhangLiang","MoYanLiang"];
      
      public var soulId:int;
      
      private var lastSoulId:int;
      
      public var passiveSkillId:int;
      
      public var cdTime:int;
      
      public var currLvl:int;
      
      public var awakeCfg:Object;
      
      private var m_deltaTime:int = 0;
      
      private var afterCDSend:Boolean;
      
      public var soulIndex:int;
      
      private var m_passiveSkillPanel:SoulPassiveSkillPanel;
      
      private var m_passiveSKill_ZhouYu:SoulPassiveSkillPanel_ZhouYu;
      
      private var m_passiveSKill_MaYunLu:SoulPassiveSkillPanel_MaYunLu;
      
      private var m_passiveSKill_YuanShao:SoulPassiveSkillPanel_YuanShao;
      
      private var m_passiveSKill_SunQuan:SoulPassiveSkillPanel_SunQuan;
      
      private var m_passiveSKill_PangTong:SoulPassiveSkillPanel_PangTong;
      
      private var m_passiveSKill_ZhangJiao:SoulPassiveSkillPanel_ZhangJiao;
      
      private var m_panel:Object;
      
      public function PassiveSkillControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : PassiveSkillControl
      {
         if(!g_instance)
         {
            g_instance = new PassiveSkillControl();
         }
         return g_instance;
      }
      
      private function initAwakeCfg() : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAwakeUpRule2");
         this.awakeCfg = null;
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SoulID"]);
               _loc4_ = int(_loc2_["Level"]);
               if(this.soulId == _loc3_ && this.currLvl + 1 == _loc4_)
               {
                  this.awakeCfg = _loc2_;
                  break;
               }
            }
         }
      }
      
      public function getPassiveSkillId() : int
      {
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         var _loc3_:int = int(_loc5_.ball.awakeLevel);
         if(_loc3_ == 0 && _loc5_.ball.itemId != 10028)
         {
            _loc3_ = 1;
         }
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAwakeUpRule2");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc4_ = int(_loc2_["SoulID"]);
               _loc6_ = int(_loc2_["Level"]);
               if(_loc5_.ball.itemId == _loc4_ && _loc3_ == _loc6_)
               {
                  return int(_loc2_["AwakeSkill"]);
               }
            }
         }
         return 0;
      }
      
      public function getShowSkill() : int
      {
         if(this.passiveSkillId == 0)
         {
            if(this.awakeCfg)
            {
               return int(this.awakeCfg["AwakeSkill"]);
            }
         }
         return this.passiveSkillId;
      }
      
      public function getSoulIndex() : int
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < SOUL_ID.length)
         {
            if(this.soulId == SOUL_ID[_loc1_])
            {
               return _loc1_;
            }
            _loc1_++;
         }
         return 0;
      }
      
      public function openPassiveSKillPanel() : void
      {
         this.soulId = SoulModel.getInstance().curShowSoul.itemId;
         this.soulIndex = getSoulIndex();
         this.initAwakeCfg();
         switch(this.soulId)
         {
            case SOUL_ID[0]:
               if(!m_passiveSkillPanel)
               {
                  m_passiveSkillPanel = new SoulPassiveSkillPanel();
               }
               m_passiveSkillPanel.show();
               break;
            case SOUL_ID[1]:
               if(!m_passiveSKill_ZhouYu)
               {
                  m_passiveSKill_ZhouYu = new SoulPassiveSkillPanel_ZhouYu();
               }
               m_passiveSKill_ZhouYu.show();
               break;
            case SOUL_ID[2]:
               if(!m_passiveSKill_MaYunLu)
               {
                  m_passiveSKill_MaYunLu = new SoulPassiveSkillPanel_MaYunLu();
               }
               m_passiveSKill_MaYunLu.show();
               break;
            case SOUL_ID[3]:
               if(!m_passiveSKill_YuanShao)
               {
                  m_passiveSKill_YuanShao = new SoulPassiveSkillPanel_YuanShao();
               }
               m_passiveSKill_YuanShao.show();
               break;
            case SOUL_ID[4]:
               if(!m_passiveSKill_SunQuan)
               {
                  m_passiveSKill_SunQuan = new SoulPassiveSkillPanel_SunQuan();
               }
               m_passiveSKill_SunQuan.show();
               break;
            case SOUL_ID[5]:
               if(!m_passiveSKill_ZhangJiao)
               {
                  m_passiveSKill_ZhangJiao = new SoulPassiveSkillPanel_ZhangJiao();
               }
               m_passiveSKill_ZhangJiao.show();
               break;
            default:
               if(this.lastSoulId != this.soulId)
               {
                  m_panel = new SoulPassiveSkillPanel_PangTong();
               }
               m_panel.show();
         }
         this.lastSoulId = this.soulId;
         Send.sendGetAwakePassiveSkill();
      }
      
      public function closePassiveSKillPanel() : void
      {
         if(m_passiveSkillPanel && m_passiveSkillPanel.isPopUp)
         {
            m_passiveSkillPanel.hide();
         }
         if(m_passiveSKill_ZhouYu && m_passiveSKill_ZhouYu.isPopUp)
         {
            m_passiveSKill_ZhouYu.hide();
         }
         if(m_passiveSKill_MaYunLu && m_passiveSKill_MaYunLu.isPopUp)
         {
            m_passiveSKill_MaYunLu.hide();
         }
         if(m_passiveSKill_YuanShao && m_passiveSKill_YuanShao.isPopUp)
         {
            m_passiveSKill_YuanShao.hide();
         }
         if(m_passiveSKill_SunQuan && m_passiveSKill_SunQuan.isPopUp)
         {
            m_passiveSKill_SunQuan.hide();
         }
         if(m_passiveSKill_ZhangJiao && m_passiveSKill_ZhangJiao.isPopUp)
         {
            m_passiveSKill_ZhangJiao.hide();
         }
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function refresh(param1:int) : void
      {
         if(PassiveSkillControl.getInstance().cdTime > 0)
         {
            if(this.checkOpenPanel())
            {
               if(!this.afterCDSend)
               {
                  this.afterCDSend = true;
               }
               m_deltaTime += param1;
               if(m_deltaTime >= 1000)
               {
                  this.refreshTime();
                  m_deltaTime = 0;
               }
            }
         }
         else if(this.afterCDSend)
         {
            Send.sendGetAwakePassiveSkill();
            this.afterCDSend = false;
         }
      }
      
      public function refreshTime() : void
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = this.cdTime - _loc2_;
         if(this.m_passiveSkillPanel && this.m_passiveSkillPanel.isPopUp)
         {
            this.m_passiveSkillPanel.refreshCDTime(_loc1_);
         }
         if(this.m_passiveSKill_ZhouYu && this.m_passiveSKill_ZhouYu.isPopUp)
         {
            this.m_passiveSKill_ZhouYu.refreshCDTime(_loc1_);
         }
         if(this.m_passiveSKill_MaYunLu && this.m_passiveSKill_MaYunLu.isPopUp)
         {
            this.m_passiveSKill_MaYunLu.refreshCDTime(_loc1_);
         }
         if(this.m_passiveSKill_YuanShao && this.m_passiveSKill_YuanShao.isPopUp)
         {
            this.m_passiveSKill_YuanShao.refreshCDTime(_loc1_);
         }
         if(this.m_passiveSKill_SunQuan && this.m_passiveSKill_SunQuan.isPopUp)
         {
            this.m_passiveSKill_SunQuan.refreshCDTime(_loc1_);
         }
         if(this.m_passiveSKill_ZhangJiao && this.m_passiveSKill_ZhangJiao.isPopUp)
         {
            this.m_passiveSKill_ZhangJiao.refreshCDTime(_loc1_);
         }
         if(m_panel && m_panel.isPopUp)
         {
            this.m_panel.refreshCDTime(_loc1_);
         }
      }
      
      public function getCDTime() : int
      {
         return int(this.awakeCfg["UpCdTime"]) * 3600;
      }
      
      public function updatePanelData() : void
      {
         this.initAwakeCfg();
         if(m_passiveSkillPanel && m_passiveSkillPanel.isPopUp)
         {
            m_passiveSkillPanel.update();
         }
         if(m_passiveSKill_ZhouYu && m_passiveSKill_ZhouYu.isPopUp)
         {
            m_passiveSKill_ZhouYu.update();
         }
         if(m_passiveSKill_MaYunLu && m_passiveSKill_MaYunLu.isPopUp)
         {
            m_passiveSKill_MaYunLu.update();
         }
         if(m_passiveSKill_YuanShao && m_passiveSKill_YuanShao.isPopUp)
         {
            m_passiveSKill_YuanShao.update();
         }
         if(m_passiveSKill_SunQuan && m_passiveSKill_SunQuan.isPopUp)
         {
            m_passiveSKill_SunQuan.update();
         }
         if(m_passiveSKill_ZhangJiao && m_passiveSKill_ZhangJiao.isPopUp)
         {
            m_passiveSKill_ZhangJiao.update();
         }
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      public function checkOpenPanel() : Boolean
      {
         if(m_passiveSkillPanel && m_passiveSkillPanel.isPopUp)
         {
            return true;
         }
         if(m_passiveSKill_ZhouYu && m_passiveSKill_ZhouYu.isPopUp)
         {
            return true;
         }
         if(m_passiveSKill_MaYunLu && m_passiveSKill_MaYunLu.isPopUp)
         {
            return true;
         }
         if(m_passiveSKill_YuanShao && m_passiveSKill_YuanShao.isPopUp)
         {
            return true;
         }
         if(m_passiveSKill_SunQuan && m_passiveSKill_SunQuan.isPopUp)
         {
            return true;
         }
         if(m_passiveSKill_ZhangJiao && m_passiveSKill_ZhangJiao.isPopUp)
         {
            return true;
         }
         if(m_panel && m_panel.isPopUp)
         {
            return true;
         }
         return false;
      }
   }
}

