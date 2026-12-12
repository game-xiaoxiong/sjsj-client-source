package func.kingdom.donateRank.bless
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.kingdom.donateRank.KingdomDonateControl;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class MidAutumnBlessPanel extends F_window
   {
      
      private var m_txtName:F_label;
      
      private var m_txtDescribe:F_label;
      
      private var m_bmAvatar:ResetBitmap;
      
      private var m_id:int;
      
      public function MidAutumnBlessPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         moveable = false;
         m_resourceList = ["Kingdom"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_MidAutumn_Bless_Mc") as MovieClip;
         m_txtName = new F_label(m_mainView["fla_txtName"] as TextField);
         m_txtName.text = GameData.me.name;
         m_txtDescribe = new F_label(m_mainView["fla_txtDescription"] as TextField);
         m_bmAvatar = new ResetBitmap();
         (m_mainView["fla_mcAvatarHolder"] as MovieClip).addChild(m_bmAvatar);
         m_mainView.x = 270;
         m_mainView.y = 40;
         super.createChildren();
         this.update();
      }
      
      public function resetPanel(param1:int) : void
      {
         m_id = param1;
         if(!this.isPopUp)
         {
            super.show();
         }
         if(this.m_loadCompleted)
         {
            this.update();
         }
      }
      
      override public function show() : void
      {
         if(m_id > 0)
         {
            super.show();
         }
         else
         {
            resetPanel(1);
         }
      }
      
      private function update() : void
      {
         var _loc2_:int = 0;
         switch(m_id - 1)
         {
            case 0:
               m_txtDescribe.text = "遥遥千里来相聚，但邀明月代传情。\n天命小武将，刘备代表《神将世界》送你一份中秋贺礼，祝中秋节快乐！";
               _loc2_ = 10026;
               break;
            case 1:
               m_txtDescribe.text = "明月共美酒，畅饮到天明。\n香香代表《神将世界》送你一份中秋贺礼，祝你阖家幸福，团团圆圆！";
               _loc2_ = 10039;
               break;
            case 2:
               m_txtDescribe.text = "中秋到了，本天师为你的“月饼烤炉”送月饼来啦。回礼就免了，下次遇到强敌，别忘记为我挡箭→_→";
               _loc2_ = 10070;
               break;
            case 3:
               m_txtDescribe.text = "中秋到啦好热闹，我们送你一个【超级月饼】，好好品尝吧！有空一起去打犬神，好玩的很，哈哈。";
               _loc2_ = 10076;
               break;
            default:
               m_txtDescribe.text = "中秋快乐~";
               _loc2_ = 10065;
         }
         var _loc1_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc2_);
         m_bmAvatar.getBitmapDataByStr(_loc1_.avatarLarge);
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         if(m_id == 4)
         {
            KingdomDonateControl.getInstance().checkToGetReward(3);
         }
         else
         {
            KingdomDonateControl.getInstance().checkToGetReward(m_id);
         }
      }
   }
}

