package newFunc.starNightDance
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   
   public class HitOffAvatar
   {
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_mcAvatarEff:MovieClip;
      
      private var m_mcAvatarSelect:MovieClip;
      
      private var m_soulId:int;
      
      private var m_avatarArr:Array;
      
      private var m_lineArr:Array;
      
      public function HitOffAvatar(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_content.mouseEnabled = true;
         m_content.buttonMode = true;
         m_content.mouseChildren = true;
         m_content.addEventListener("click",onClick);
         m_soulAvatar = new ResetBitmap();
         m_mcAvatarHolder = this.m_content["fla_mcAvatarHolder"] as MovieClip;
         m_mcAvatarHolder.addChild(this.m_soulAvatar);
         m_mcAvatarEff = this.m_content["fla_mcAvatarEff"] as MovieClip;
         m_mcAvatarEff.visible = false;
         m_mcAvatarSelect = this.m_content["fla_mcAvatarSelect"] as MovieClip;
         m_mcAvatarSelect.visible = false;
      }
      
      public function clean() : void
      {
         m_mcAvatarSelect.visible = false;
      }
      
      public function resetData(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         m_soulId = param1;
         var _loc2_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(param1);
         if(_loc2_)
         {
            m_soulAvatar.getBitmapDataByStr(_loc2_.circleBattleAvatar,15);
         }
         var _loc3_:Boolean = false;
         m_avatarArr = StarNightDanceControl.getInstance().avatarArr;
         m_lineArr = StarNightDanceControl.getInstance().lineArr;
         _loc4_ = 0;
         while(_loc4_ < m_avatarArr.length)
         {
            _loc5_ = 0;
            while(_loc5_ < m_lineArr.length)
            {
               if(m_lineArr[_loc5_][0] == m_index || m_lineArr[_loc5_][1] == m_index)
               {
                  if(StarNightDanceControl.getInstance().isGuanFangQY(m_lineArr[_loc5_][0],m_lineArr[_loc5_][1]))
                  {
                     _loc3_ = true;
                  }
               }
               _loc5_++;
            }
            _loc4_++;
         }
         if(_loc3_)
         {
            m_mcAvatarEff.gotoAndStop(2);
         }
         else
         {
            m_mcAvatarEff.gotoAndStop(1);
         }
         m_mcAvatarEff.visible = param1;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:SoulAvatarData = null;
         var _loc3_:SoulAvatarData = null;
         var _loc4_:PromptMsgCanCallBack = null;
         if(StarNightDanceControl.getInstance().selectId != m_index)
         {
            StarNightDanceControl.getInstance().selectId = m_index;
            if(!StarNightDanceControl.getInstance().firstSelect || !StarNightDanceControl.getInstance().secondSelect)
            {
               if(StarNightDanceControl.getInstance().firstSelect && !StarNightDanceControl.getInstance().secondSelect)
               {
                  StarNightDanceControl.getInstance().secondSelect = m_index;
                  _loc6_ = int(m_avatarArr[StarNightDanceControl.getInstance().firstSelect - 1]);
                  _loc5_ = int(m_avatarArr[StarNightDanceControl.getInstance().secondSelect - 1]);
                  _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc6_);
                  _loc3_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc5_);
                  if(!StarNightDanceControl.getInstance().m_alert)
                  {
                     _loc4_ = new PromptMsgCanCallBack("你确认消耗【传讯飞星*5】将<font color=\'#ff0063\'>" + _loc2_.name + "</font>和<font color=\'#ff0063\'>" + _loc3_.name + "</font>结缘吗?","系统提示",2,onGo);
                     _loc4_.noCallBack = onNoCallBack;
                     _loc4_.closeCallBack = onNoCallBack;
                     _loc4_.checkLabel = "本次登录不再提示";
                     _loc4_.checkBoxCallBack = onCheckBoxCallBack;
                     _loc4_.noLabel = "我再想想";
                     PromptWindowControl.getInstance().prompt(_loc4_);
                  }
                  else
                  {
                     this.onGo();
                  }
               }
               else if(!StarNightDanceControl.getInstance().firstSelect)
               {
                  StarNightDanceControl.getInstance().firstSelect = m_index;
               }
               m_mcAvatarSelect.visible = true;
               if(StarNightDanceControl.getInstance().firstSelect == 0 && StarNightDanceControl.getInstance().secondSelect == 0)
               {
                  m_mcAvatarSelect.visible = false;
               }
               trace("[1]记录first:" + StarNightDanceControl.getInstance().firstSelect,",Second:" + StarNightDanceControl.getInstance().secondSelect,"SelectId:" + StarNightDanceControl.getInstance().selectId);
            }
            else
            {
               trace("[2]记录first:" + StarNightDanceControl.getInstance().firstSelect,",Second:" + StarNightDanceControl.getInstance().secondSelect,"SelectId:" + StarNightDanceControl.getInstance().selectId);
            }
         }
         else
         {
            trace("[3]记录first:" + StarNightDanceControl.getInstance().firstSelect,",Second:" + StarNightDanceControl.getInstance().secondSelect,"SelectId:" + StarNightDanceControl.getInstance().selectId);
         }
      }
      
      private function onGo() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = StarNightDanceControl.getInstance().firstSelect;
         var _loc2_:int = StarNightDanceControl.getInstance().secondSelect;
         var _loc6_:int = StarNightDanceControl.getInstance().selectPosition;
         var _loc5_:Array = StarNightDanceControl.getInstance().lineArr;
         var _loc1_:Boolean = true;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            if(_loc5_[_loc4_][0] == _loc3_ && _loc5_[_loc4_][1] == _loc2_ || _loc5_[_loc4_][0] == _loc2_ && _loc5_[_loc4_][1] == _loc3_)
            {
               _loc1_ = false;
            }
            _loc4_++;
         }
         if(_loc1_)
         {
            StarNightDanceSend.requestRedLineLink(m_avatarArr[_loc3_ - 1],m_avatarArr[_loc2_ - 1],_loc6_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("已经结缘过了");
            StarNightDanceControl.getInstance().updateHitOffPanel();
         }
         trace("所属舞池：" + _loc6_ + "号 ,SENDING武魂:" + m_avatarArr[_loc3_ - 1] + " " + m_avatarArr[_loc2_ - 1]);
      }
      
      private function onNoCallBack() : void
      {
         StarNightDanceControl.getInstance().updateHitOffPanel();
         PromptControl.getInstance().autoDestroyText("已取消");
         trace("[4]记录first:" + StarNightDanceControl.getInstance().firstSelect,",Second:" + StarNightDanceControl.getInstance().secondSelect,"SelectId:" + StarNightDanceControl.getInstance().selectId);
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         StarNightDanceControl.getInstance().m_alert = param1;
      }
   }
}

