package control.catchCat
{
   import Loading.LoadingConf;
   import cfg.Global;
   import com.unicom.UnicomRateCount;
   import control.TimeManage;
   import control.buff.IBuffContainer;
   import control.data.DataActionControl;
   import control.data.DataSkillControl;
   import control.prompt.PromptWindowControl;
   import data.ActionData;
   import data.CatchSoulData;
   import data.GameData;
   import data.LogOnData;
   import data.ServerList;
   import data.ShootData;
   import data.skill.SkillData;
   import data.soul.CatchData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   
   public class CatchCatCheck
   {
      
      private static const CHECK_TYPE_ACT_BODY:int = 1;
      
      private static const CHECK_TYPE_SHOOT_SKILL:int = 2;
      
      private static const CHECK_TYPE_SKILL:int = 3;
      
      private static var g_instance:CatchCatCheck;
      
      private static var g_is_checkout:Boolean;
      
      private var m_catchCat:String;
      
      private var m_soulLog:Array = [];
      
      public function CatchCatCheck()
      {
         super();
         initData();
      }
      
      public static function getInstance() : CatchCatCheck
      {
         if(!g_instance)
         {
            g_instance = new CatchCatCheck();
         }
         return g_instance;
      }
      
      public static function checkoutOther(param1:String = "你作弊了", param2:int = 1) : void
      {
         if(!g_is_checkout)
         {
            LogOnData.cheatType = param2;
         }
         if(!LoadingConf.g_releaseVer || Boolean(LoadingConf.g_insideVer))
         {
            PromptControl.getInstance().debugText(param1);
         }
         g_is_checkout = true;
      }
      
      public static function checkActBody(param1:ActionData) : Boolean
      {
         var _loc2_:CheckByteArray = new CheckByteArray();
         _loc2_.key = param1.checkKey;
         _loc2_.encryptUTF(param1.m_id.toString());
         _loc2_.encryptUTF(param1.m_rid.toString());
         _loc2_.encryptUTF(param1.m_fNum.toString());
         _loc2_.encryptUTF(param1.m_width.toString());
         _loc2_.encryptUTF(param1.m_x.toString());
         _loc2_.encryptUTF(param1.m_y.toString());
         _loc2_.encryptUTF(param1.m_dStiff.toString());
         _loc2_.encryptUTF(param1.m_dIval.join());
         _loc2_.encryptUTF(param1.m_cName);
         if(param1.checkAnswer != _loc2_.answer)
         {
            return false;
         }
         return true;
      }
      
      public static function checkSkillShoot(param1:ShootData) : Boolean
      {
         var _loc2_:CheckByteArray = new CheckByteArray();
         _loc2_.key = param1.checkKey;
         _loc2_.encryptUTF(param1.duration.join());
         _loc2_.encryptUTF(param1.speedX + "," + param1.speedY + "," + param1.speedZ);
         _loc2_.encryptUTF(param1.isHung.toString());
         _loc2_.encryptUTF(param1.throwSubItem.toString());
         _loc2_.encryptUTF(param1.showDelayTime.toString());
         _loc2_.encryptUTF(param1.trajectory.toString());
         _loc2_.encryptUTF(param1.placeX + "," + param1.placeY + "," + param1.placeZ);
         _loc2_.encryptUTF(param1.rangeX + "," + param1.rangeY + "," + param1.rangeZ + "," + param1.rangeR);
         _loc2_.encryptUTF(param1.lifecycle.toString());
         _loc2_.encryptUTF(param1.hitSpace.toString());
         _loc2_.encryptUTF(param1.disappearMoed.toString());
         _loc2_.encryptUTF(param1.subFlyItem.join());
         if(param1.checkAnswer != _loc2_.answer)
         {
            return false;
         }
         return true;
      }
      
      public static function checkSkill(param1:SkillData) : Boolean
      {
         var _loc2_:CheckByteArray = new CheckByteArray();
         _loc2_.key = param1.checkKey;
         _loc2_.encryptUTF(param1.type.toString());
         _loc2_.encryptUTF(param1.skillItemid.join());
         _loc2_.encryptUTF(param1.autoCast.toString());
         _loc2_.encryptUTF(param1.prevSkill.join());
         _loc2_.encryptUTF(param1.prevAction.join());
         _loc2_.encryptUTF(param1.nextSkill.join());
         _loc2_.encryptUTF(param1.isEffectByGravity.toString());
         _loc2_.encryptUTF(param1.isReleaseWhenHurt.toString());
         if(param1.prepareAction != 0)
         {
            _loc2_.encryptUTF(param1.prepareAction.toString());
         }
         _loc2_.encryptUTF(param1.prepareTime.toString());
         _loc2_.encryptUTF(param1.hurtAction.toString());
         _loc2_.encryptUTF(param1.hitDelay.toString());
         _loc2_.encryptUTF(param1.hitStop.toString());
         _loc2_.encryptUTF(param1.damageDelay.join());
         if(param1.checkAnswer != _loc2_.answer)
         {
            return false;
         }
         return true;
      }
      
      private static function tableToString(param1:Array) : String
      {
         var _loc2_:int = 0;
         if(param1.length <= 1)
         {
            return param1.toString();
         }
         var _loc3_:String = param1[0].toString();
         _loc2_ = 1;
         while(_loc2_ < param1.length)
         {
            _loc3_ += ";" + param1[1].toString();
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function checkData() : void
      {
         if(checkAllSoul() && checkMySkill())
         {
            PromptControl.getInstance().debugText("通过校验");
         }
      }
      
      public function checkSkillInside() : void
      {
         var _loc2_:Boolean = false;
         var _loc4_:Array = null;
         var _loc3_:PromptMsgCanCallBack = null;
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer)
         {
            _loc4_ = GameData.g_skillAll.getValues();
            for each(var _loc1_:SkillData in _loc4_)
            {
               if(!checkSkill(_loc1_))
               {
                  trace(_loc1_.id);
                  _loc2_ = true;
               }
            }
            if(_loc2_)
            {
               _loc3_ = new PromptMsgCanCallBack("Skill表检查失败","系统提示");
               PromptWindowControl.getInstance().prompt(_loc3_);
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("表检查成功");
            }
         }
      }
      
      public function checkShootSkillInside() : void
      {
         var _loc2_:Boolean = false;
         var _loc4_:Array = null;
         var _loc3_:PromptMsgCanCallBack = null;
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer)
         {
            _loc4_ = DataSkillControl.getInstance().getCheckShootList();
            for each(var _loc1_:ShootData in _loc4_)
            {
               if(!checkSkillShoot(_loc1_))
               {
                  trace(_loc1_.shootid);
                  _loc2_ = true;
               }
            }
            if(_loc2_)
            {
               _loc3_ = new PromptMsgCanCallBack("ShootSkill表检查失败","系统提示");
               PromptWindowControl.getInstance().prompt(_loc3_);
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("表检查成功");
            }
         }
      }
      
      private function checkReleaseOrInside() : Boolean
      {
         return LoadingConf.g_insideVer || !LoadingConf.g_releaseVer;
      }
      
      public function checkActBodyInside() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:PromptMsgCanCallBack = null;
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer)
         {
            for each(var _loc1_:CatchData in CatchSoulData.getInstance().getList())
            {
               if(!checkOneSoul(_loc1_.itemId))
               {
                  _loc2_ = true;
               }
            }
            if(_loc2_)
            {
               _loc3_ = new PromptMsgCanCallBack("Act_body表检查失败","系统提示");
               PromptWindowControl.getInstance().prompt(_loc3_);
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("表检查成功");
            }
         }
      }
      
      private function checkMySkill() : Boolean
      {
         var _loc2_:Array = GameData.g_skillList.getValues();
         for each(var _loc1_:SkillData in _loc2_)
         {
            if(!checkOneSkill(_loc1_))
            {
               return false;
            }
         }
         return true;
      }
      
      private function checkOneSkill(param1:SkillData) : Boolean
      {
         if(!checkSkill(param1))
         {
            checkOutOneItem(3,param1.id);
            return false;
         }
         for each(var _loc2_:int in param1.skillItemid)
         {
            if(!checkOneShootSkill(_loc2_))
            {
               return false;
            }
         }
         return true;
      }
      
      private function checkOneShootSkill(param1:int) : Boolean
      {
         var _loc3_:ShootData = DataSkillControl.getInstance().getShootSkillDataFromListOrXML(param1);
         if(_loc3_)
         {
            if(!checkSkillShoot(_loc3_))
            {
               checkOutOneItem(2,param1);
               return false;
            }
            for each(var _loc2_:int in _loc3_.subFlyItem)
            {
               if(!checkOneShootSkill(_loc2_))
               {
                  return false;
               }
            }
         }
         return true;
      }
      
      private function checkAllSoul() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:SoulSlotData = null;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc2_ = SoulModel.getInstance().getSoul(_loc1_);
            if(_loc2_ && _loc2_.ball)
            {
               if(!checkOneSoul(_loc2_.ball.itemId))
               {
                  return false;
               }
            }
            _loc1_++;
         }
         return true;
      }
      
      private function checkOneSoul(param1:int) : Boolean
      {
         if(m_soulLog[param1])
         {
            return true;
         }
         var _loc3_:Array = DataActionControl.getInstance().getAllPlayerActionData("ACT_body",param1,0,-1);
         for each(var _loc2_:ActionData in _loc3_)
         {
            if(!checkActBody(_loc2_))
            {
               checkOutOneItem(1,param1);
               return false;
            }
         }
         return true;
      }
      
      private function checkOutOneItem(param1:int, param2:int) : void
      {
         var _loc3_:String = null;
         if(param1 == 1)
         {
            m_soulLog[param2] = true;
         }
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer)
         {
            switch(param1 - 1)
            {
               case 0:
                  PromptControl.getInstance().debugText("你居然改武魂动作配置，我已经把你记下了：" + param2);
                  break;
               case 1:
                  PromptControl.getInstance().debugText("你居然改飞行器配置，我已经把你记下了：" + param2);
                  break;
               case 2:
                  PromptControl.getInstance().debugText("你居然改技能配置，我已经把你记下了：" + param2);
            }
         }
         else
         {
            _loc3_ = "";
            switch(param1 - 1)
            {
               case 0:
                  _loc3_ += "有玩家修改ACT_BODY表：" + param2;
                  LogOnData.cheatType = 1;
                  break;
               case 1:
                  _loc3_ += "有玩家修改ShootSkill表：" + param2;
                  LogOnData.cheatType = 1;
                  break;
               case 2:
                  _loc3_ += "有玩家修改Skill表：" + param2;
                  LogOnData.cheatType = 1;
            }
            UnicomRateCount.GetInstance("sjsj").SendNetErrorLog(902,0,_loc3_,ServerList.gameIp,ServerList.gamePort);
         }
      }
      
      private function initData() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         m_catchCat = "";
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            _loc2_ = rand();
            if(_loc2_ < 10)
            {
               m_catchCat += _loc2_;
            }
            else if(_loc2_ < 36)
            {
               m_catchCat += String.fromCharCode(_loc2_ + 55);
            }
            else if(_loc2_ < 62)
            {
               m_catchCat += String.fromCharCode(_loc2_ + 61);
            }
            _loc1_++;
         }
         TimeManage.getInstance().add(Math.random() * 4399 + 54399,checkData);
         Global.g_LocalEvents.addEventListener("CheckoutCheat",onCheckOutCheat);
      }
      
      private function onCheckOutCheat(param1:LocalEvent) : void
      {
         var _loc2_:Array = param1.Parameter;
         var _loc3_:String = "你作弊了：" + _loc2_[0];
         checkoutOther(_loc3_,_loc2_[1]);
      }
      
      public function abc(param1:*) : String
      {
         return String(Number(param1) / 4399);
      }
      
      public function cba(param1:String) : *
      {
         return Number(param1) * 4399;
      }
      
      public function checkCheat(param1:*, param2:String) : Boolean
      {
         var _loc3_:IBuffContainer = GameData.me.buffContainer;
         if(_loc3_ != null && _loc3_.getBuffById(438) != null)
         {
            return true;
         }
         var _loc4_:String = abc(param1);
         if(param2 != _loc4_)
         {
            checkoutOther("修改移动速度");
            return true;
         }
         return false;
      }
      
      private function rand() : int
      {
         return int(Math.random() * 36);
      }
   }
}

