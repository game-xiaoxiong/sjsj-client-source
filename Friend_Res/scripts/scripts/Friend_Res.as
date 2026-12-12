package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#999999",frameRate="30")]
   public class Friend_Res extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function Friend_Res()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_FriendMainPanel"] = getDefinitionByName("SJ_FriendMainPanel") as Class;
         this.resourceDic["SJ_FriendPanel"] = getDefinitionByName("SJ_FriendPanel") as Class;
         this.resourceDic["SJ_BlackPanel"] = getDefinitionByName("SJ_BlackPanel") as Class;
         this.resourceDic["SJ_chatPanel"] = getDefinitionByName("SJ_chatPanel") as Class;
         this.resourceDic["SJ_SignRenderer"] = getDefinitionByName("SJ_SignRenderer") as Class;
         this.resourceDic["Friend_Res_PrivateChatMale"] = getDefinitionByName("Friend_Res_PrivateChatMale") as Class;
         this.resourceDic["Friend_Res_PrivateChatFemale"] = getDefinitionByName("Friend_Res_PrivateChatFemale") as Class;
         this.resourceDic["SJ_privateChatIcon"] = getDefinitionByName("SJ_privateChatIcon") as Class;
         this.resourceDic["SJ_FindPanel"] = getDefinitionByName("SJ_FindPanel") as Class;
         this.resourceDic["SJ_Inv"] = getDefinitionByName("SJ_Inv") as Class;
         this.resourceDic["SJ_SocialDesc_Mc"] = getDefinitionByName("SJ_SocialDesc_Mc") as Class;
         this.resourceDic["SJ_FriendApplyList_Mc"] = getDefinitionByName("SJ_FriendApplyList_Mc") as Class;
         this.resourceDic["SJ_SocialRelation_Mc"] = getDefinitionByName("SJ_SocialRelation_Mc") as Class;
         this.resourceDic["SJ_FriendApplyReation_Mc"] = getDefinitionByName("SJ_FriendApplyReation_Mc") as Class;
         this.resourceDic["SJ_GiveGiftPanel_Mc"] = getDefinitionByName("SJ_GiveGiftPanel_Mc") as Class;
         this.resourceDic["SJ_BatchGiveGift_Mc"] = getDefinitionByName("SJ_BatchGiveGift_Mc") as Class;
         this.resourceDic["SJ_FriendReationReward_Mc"] = getDefinitionByName("SJ_FriendReationReward_Mc") as Class;
         this.resourceDic["SJ_EditFriendNotes_Mc"] = getDefinitionByName("SJ_EditFriendNotes_Mc") as Class;
      }
   }
}

