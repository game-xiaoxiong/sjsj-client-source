package control.broadcastControl
{
   import control.HintTextControl;
   import data.HintTextData;
   import utils.StringUtil;
   
   public class BroadcastData
   {
      
      private static const m_voteContentArr:Array = ["投上了神圣的一票。大乔追赶作弊的董卓中。","投上了一票。董卓邪魅一笑，点了点头。","投上了神圣的一票。大家都开始关注努力奋斗的颜良了！",""];
      
      private static const m_monsterNameArr:Array = ["章鱼噗噜噜","章鱼噗嘟嘟","雷宝宝","史莱姆","朱雀","混沌","白虎","饕餮","青龙","火焰牛","雪山魔剑","孟获","祝融","张苞","韩当","关平","吕麒麟","文丑","甄宓","曹丕","步练师","华雄"];
      
      private static const m_soulNameArr:Array = ["大乔","董卓","颜良",""];
      
      private static const LEVEL_UP_ARR:Array = ["先去解谜杂货铺领糖果再去打副本吧!","糖果可以抵消游园会副本的DEBUFF哦~","战鬼徽章还能兑换万圣节限定头套！","不给糖就捣蛋，百鬼游园真好玩！","解谜杂货铺每天都可答一题，答对奖励2颗糖，答错奖励1颗糖~",""];
      
      private var m_type:int;
      
      private var m_content:String;
      
      private var m_pid:int;
      
      private var m_isRandom:Boolean;
      
      private var m_playerName:String;
      
      public function BroadcastData(param1:int = 0, param2:int = 0, param3:String = "")
      {
         super();
         m_type = param2;
         m_pid = param1;
         if(param3 == "")
         {
            m_isRandom = true;
            this.getRandomContent();
         }
         else
         {
            receiveContent(param3);
         }
      }
      
      public function get playerName() : String
      {
         return m_playerName;
      }
      
      private function receiveContent(param1:String) : void
      {
         var _loc5_:Array = null;
         var _loc4_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:HintTextData = null;
         switch(this.m_type)
         {
            case 0:
               m_content = param1;
               _loc5_ = StringUtil.extractStringToArray(m_content," ");
               m_playerName = _loc5_[0];
               break;
            case 1:
               _loc4_ = StringUtil.extractStringToArray(param1," ");
               _loc2_ = 4010 - 6 + int(_loc4_[1]);
               _loc3_ = HintTextControl.getInstance().getHintTextById(_loc2_);
               m_content = HintTextControl.getInstance().converMsgByArr(_loc3_.text,[_loc4_[0]]);
         }
      }
      
      private function getRandomContent() : void
      {
         var _loc2_:String = null;
         var _loc1_:String = null;
         switch(this.m_type)
         {
            case 0:
               _loc2_ = getRandomMonster();
               _loc1_ = getRandomSoul();
               m_content = _loc2_ + " " + _loc1_;
               break;
            case 1:
               m_content = LEVEL_UP_ARR[int(Math.random() * 4)];
         }
      }
      
      private function getRandomSoul() : String
      {
         var _loc1_:int = Math.random() * 9 + 1;
         switch(_loc1_ - 1)
         {
            case 0:
            case 1:
               return m_soulNameArr[0];
            case 2:
            case 3:
            case 4:
            case 5:
               return m_soulNameArr[1];
            case 6:
            case 7:
               return m_soulNameArr[2];
            case 8:
            case 9:
               return m_soulNameArr[3];
            default:
               return null;
         }
      }
      
      private function getRandomMonster() : String
      {
         var _loc1_:int = Math.random() * (m_monsterNameArr.length - 1);
         return m_monsterNameArr[_loc1_].toString();
      }
      
      private function getVoteContent() : String
      {
         var _loc4_:String = null;
         var _loc1_:String = null;
         var _loc5_:* = null;
         var _loc6_:int = 0;
         var _loc3_:String = null;
         if(m_type != 0)
         {
            return "";
         }
         var _loc2_:Object = {};
         var _loc7_:Array = StringUtil.extractStringToArray(m_content," ");
         if(m_isRandom)
         {
            _loc3_ = "\'#00ffff\'";
         }
         else
         {
            _loc3_ = "\'#ffff00\'";
         }
         _loc4_ = _loc7_[0];
         _loc1_ = _loc7_[1];
         _loc6_ = m_soulNameArr.indexOf(_loc1_);
         return "<font color=" + _loc3_ + ">" + _loc4_ + "</font>" + " 为 " + "<font color=" + _loc3_ + ">" + _loc1_ + "</font> " + m_voteContentArr[_loc6_];
      }
      
      public function getContent() : String
      {
         var _loc1_:String = "";
         switch(m_type)
         {
            case 0:
               _loc1_ = getVoteContent();
               break;
            case 1:
               _loc1_ = m_content;
         }
         return _loc1_;
      }
   }
}

