package data.examData
{
   import cfg.Global;
   
   public class ExamData
   {
      
      public static const TYPE_XIANGSHI:int = 1;
      
      public static const TYPE_HUISHI:int = 2;
      
      public static const TYPE_DIANSHI:int = 3;
      
      public static var NPC_LIST:Array = null;
      
      public static var NPC_SPACE:Array = new Array(3);
      
      public static var IS_FIX:int = 0;
      
      public static var CUR_NPC_ID:int = 0;
      
      public static var CUR_SUB_ID:int = 0;
      
      public static var CUR_SUB_TYPE:int = 0;
      
      public static var CUR_SUB_NUM:int = 0;
      
      public static var CUR_SUB_INDEX:int = 0;
      
      public static var CUR_SUB_ERR:int = 0;
      
      public static var CUR_SUB_BRIBE:int = 0;
      
      public static var CUR_SUB_KONGFU:int = 0;
      
      public static var CUR_EXAM_NUM:int = 0;
      
      public static var SUB_MAX:int = 5;
      
      public static var CUR_SUBJECT_NUM:int = 0;
      
      public static var BribleTimes_Arr:Array = new Array(3);
      
      public static var KongFuTimes_Arr:Array = new Array(3);
      
      public static var BribleMoney_Arr:Array = new Array(3);
      
      public function ExamData()
      {
         super();
      }
      
      public static function initData() : void
      {
         var t_xml:* = null;
         var t_list:* = null;
         var t_str:* = null;
         NPC_LIST = new Array();
         t_xml = Global.g_ResourcesManager.getResXML("examCfg");
         var i:int = 1;
         while(i <= 3)
         {
            t_list = t_xml.item.(@id == i);
            t_str = t_list.attribute("npc");
            NPC_LIST = NPC_LIST.concat(t_str.split(/,/));
            NPC_SPACE[i - 1] = int(t_list.attribute("npcNum"));
            BribleTimes_Arr[i - 1] = int(t_list.attribute("BribeTimes"));
            KongFuTimes_Arr[i - 1] = int(t_list.attribute("KongFuTimes"));
            BribleMoney_Arr[i - 1] = int(t_list.attribute("BribeAmount"));
            i += 1;
         }
      }
      
      public static function getCurType() : int
      {
         var _loc1_:int = NPC_LIST.indexOf(CUR_NPC_ID.toString());
         if(_loc1_ >= 0 && _loc1_ <= NPC_SPACE[0])
         {
            return TYPE_XIANGSHI;
         }
         if(_loc1_ > NPC_SPACE[0] && _loc1_ <= NPC_SPACE[1])
         {
            return TYPE_HUISHI;
         }
         if(_loc1_ == NPC_SPACE[2])
         {
            return TYPE_DIANSHI;
         }
         return 0;
      }
      
      public static function getMaxExam() : String
      {
         return "共" + CUR_SUB_NUM + "题   ";
      }
      
      public static function getCurExam() : String
      {
         return "第" + CUR_SUB_INDEX + "题";
      }
      
      public static function getCurExamNum() : String
      {
         if(CUR_NPC_ID == NPC_LIST[0] && CUR_SUB_INDEX == 1)
         {
            return "大唐第" + CUR_EXAM_NUM + "次科举考试乡试开始";
         }
         if(CUR_NPC_ID == NPC_LIST[5] && CUR_SUB_INDEX == 1)
         {
            return "大唐第" + CUR_EXAM_NUM + "次科举考试会试开始";
         }
         if(CUR_NPC_ID == NPC_LIST[10] && CUR_SUB_INDEX == 1)
         {
            return "大唐第" + CUR_EXAM_NUM + "次科举考试殿试开始";
         }
         return "";
      }
      
      public static function getSubType(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case 1:
               _loc2_ = "游戏知识";
               break;
            case 2:
               _loc2_ = "历史典故";
               break;
            case 3:
               _loc2_ = "智力测试";
               break;
            case 4:
               _loc2_ = "生活常识";
         }
         return _loc2_;
      }
      
      public static function getAnswer(param1:int) : String
      {
         if(param1 > 0)
         {
            return "太厉害了,你的答案完全正确!";
         }
         var _loc3_:int = int(CUR_SUB_ERR - 1);
         CUR_SUB_ERR = _loc3_;
         if(CUR_SUB_ERR < 0)
         {
            return "很遗憾,回答错误,考试失败";
         }
         return "很遗憾,回答错误,你当前可回答错误次数为" + CUR_SUB_ERR;
      }
      
      public static function getCurNpcName() : String
      {
         var t_str:* = "";
         var t_npcXML:* = Global.g_ResourcesManager.getResXML("npc");
         t_str = XML(t_npcXML.item.(@id == ExamData.CUR_NPC_ID)).@name;
         return t_str;
      }
      
      public static function getNpcNameAndLink(param1:String) : String
      {
         var _arg1:String = param1;
         var t_str:* = null;
         var t_npcXML:* = null;
         var t_list:* = null;
         var _id:* = _arg1;
         t_str = "<font color=\'#89fd3c\'><a href=\"event:";
         t_npcXML = Global.g_ResourcesManager.getResXML("examNpc");
         t_list = XML(t_npcXML.item.(@id == _id));
         t_str += t_list.attribute("type") + "," + t_list.attribute("mapID") + "," + t_list.attribute("mapX") + "," + t_list.attribute("mapY") + "," + _id + "\">";
         t_str += "<u>" + t_list.attribute("npcName") + "</u></a></font>";
         return t_str;
      }
      
      public static function getBtnBrible() : Boolean
      {
         var _loc1_:int = getCurType();
         if(BribleTimes_Arr[_loc1_ - 1] != 0)
         {
            return true;
         }
         return false;
      }
      
      public static function getNeedMoney() : int
      {
         var _loc1_:int = getCurType();
         return BribleMoney_Arr[_loc1_ - 1] * Math.pow(2,CUR_SUB_BRIBE);
      }
      
      public static function getKongFu() : Boolean
      {
         var _loc1_:int = getCurType();
         if(KongFuTimes_Arr[_loc1_ - 1] != 0)
         {
            return true;
         }
         return false;
      }
      
      public static function getNextNpc() : String
      {
         var _loc1_:String = "";
         if(CUR_SUB_ERR < 0)
         {
            return "很遗憾,回答错误。考试失败,请下次努力！";
         }
         if(CUR_SUB_INDEX == CUR_SUB_NUM)
         {
            if(NPC_LIST.indexOf(CUR_NPC_ID.toString()) == NPC_SPACE[0])
            {
               return "恭喜你顺利通过乡试,请到" + getNpcNameAndLink(NPC_LIST[NPC_SPACE[0] + 1]) + "那里参加会试";
            }
            if(NPC_LIST.indexOf(CUR_NPC_ID.toString()) == NPC_SPACE[1])
            {
               return "恭喜你顺利通过会试！不知道能不能进入殿试呢,请留意稍后的通知";
            }
            if(NPC_LIST.indexOf(CUR_NPC_ID.toString()) == NPC_SPACE[2])
            {
               return "恭喜你顺利完成殿试！不知道能不能高中状元呢？请留意稍后的通知";
            }
         }
         var _loc2_:int = int(NPC_LIST[NPC_LIST.indexOf(CUR_NPC_ID.toString())]);
         if(_loc2_ == 0)
         {
            return "完毕";
         }
         switch(_loc2_.toString())
         {
            case NPC_LIST[0]:
               _loc1_ = "恭喜你,你通过了我这一关,请找" + getNpcNameAndLink(NPC_LIST[1].toString()) + "继续答题";
               break;
            case NPC_LIST[1]:
               _loc1_ = "恭喜你,你通过了我这一关,请找" + getNpcNameAndLink(NPC_LIST[2].toString()) + "继续答题";
               break;
            case NPC_LIST[2]:
               _loc1_ = "恭喜你,你通过了我这一关,请找" + getNpcNameAndLink(NPC_LIST[3].toString()) + "继续答题";
               break;
            case NPC_LIST[3]:
               _loc1_ = "恭喜你,你通过了我这一关,请找" + getNpcNameAndLink(NPC_LIST[4].toString()) + "继续答题";
               break;
            case NPC_LIST[4]:
               _loc1_ = "恭喜你,你通过了我这一关,请找" + getNpcNameAndLink(NPC_LIST[5].toString()) + "继续答题";
               break;
            case NPC_LIST[5]:
               _loc1_ = "恭喜你,你通过了我这一关,请找" + getNpcNameAndLink(NPC_LIST[6].toString()) + "继续答题";
               break;
            case NPC_LIST[6]:
               _loc1_ = "恭喜你,你通过了我这一关,请找" + getNpcNameAndLink(NPC_LIST[7].toString()) + "继续答题";
               break;
            case NPC_LIST[7]:
               _loc1_ = "恭喜你,你通过了我这一关,请找" + getNpcNameAndLink(NPC_LIST[8].toString()) + "继续答题";
               break;
            case NPC_LIST[8]:
               _loc1_ = "恭喜你,你通过了我这一关,请找" + getNpcNameAndLink(NPC_LIST[9].toString()) + "继续答题";
               break;
            case NPC_LIST[9]:
               _loc1_ = "恭喜你,你通过了我这一关,请找" + getNpcNameAndLink(NPC_LIST[10].toString()) + "继续答题";
               break;
            case NPC_LIST[10]:
               _loc1_ = "恭喜你,你通过了我这一关,请找" + getNpcNameAndLink(NPC_LIST[10].toString()) + "继续答题";
         }
         return _loc1_;
      }
   }
}

